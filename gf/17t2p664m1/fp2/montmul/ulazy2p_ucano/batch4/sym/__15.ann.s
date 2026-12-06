// @id: gf_fp2_4x_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__15
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, word-paired-complement, fmov-pack
// @parent: gf_fp2_4x_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__14
// @note: Four straight-line products. Address far input windows with a region-local slot base. Pass both native half sums and all twelve paired SIMD digit vectors across each in-body slot boundary. Use paired radix-30 SIMD Karatsuba and nested integer leaves, then share the complemented imaginary diagonal across both positive word-sized quotients.

// x0 = out, x1 = a, x2 = b. Each buffer contains four consecutive Fp2 elements. Eleven little-endian words per coefficient, inputs in [0,2p), outputs in [0,p), R = 2^704.
//
// p = 17*2^664-1. Each Fp2 element stores the real coefficient at byte 0 and the
// imaginary coefficient at byte 88, both in little-endian 64-bit words.
// x<name> and v<name> are symbolic. Names such as x0 and v16 refer to architectural
// registers in this source.
//
// For a = a0 + i*a1 and b = b0 + i*b1 with i^2 = -1, use three Gauss products.
// C = a0*b0, D = a1*b1, E = (a0+a1)*(b0+b1).
// The real numerator is C-D and the imaginary one is E-C-D. Each input coefficient
// is independently in [0,2p).
//
// Each of C, D and E uses the same split. Write u = uL + Y*uH, v = vL + Y*vH with Y =
// 2^320. NEON lane 0 computes L = uL*vL and lane 1 computes H = uH*vH. The integer
// path computes P = (uL+uH)*(vL+vH), giving the cross term M = P-L-H.
//
// For T = L+Y*M+Y^2*H, the implemented fold is
// F(T) = (H + floor(M/Y)) + K*(L + Y*(M mod Y)), K = 17*2^24.
// K*Y^2 = p+1, so F(T) represents K*T modulo p. Dividing it by W = 2^64 in the field
// supplies the remaining factor and yields T/R for R = 2^704.
//
// The output stage sets S = 2^32*p + W - F(D). F(C)+S feeds the real quotient.
// F(E)+(S-F(C)) feeds the imaginary quotient. The shared W gives both quotients the
// +1 consumed by canonicalization.
//
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano:
    // Four 176-byte products share this 144-byte frame. Each slot has three zones in
    // C, D, E order. When E is finishing, the code prepares the real operands of the
    // next slot. Buffer offsets and the corresponding producer and consumer are
    // marked in place.
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
// Slot 0, real diagonal C = a0*b0. Read the two real coefficients at byte +0 and
// split each at word 5. The folded C stays live for D and E.
slothy_zone0_begin:
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldr x<native10>, [x1, #80] // @slothy:reads=[batch_word10]
    // Split each coefficient at native word 5. For each 60-bit window, UZP1 and the
    // 30-bit mask pack four 32-bit elements [lo_j, hi_j, lo_(j+1), hi_(j+1)], where
    // lo and hi refer to the two halves of one coefficient.
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    // The last 60-bit window starts at bit 300 of each half. The low half has just 20
    // bits left. UBFX zero-fills its remaining digit so bits from the high half
    // cannot enter L.
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga5>.4s, v<slices>.4s, v<odd>.4s
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    // left_sum0..5 hold uL+uH. The sixth word includes the carry and the top word of
    // uH. Prepare right_sum0..5 from v in the same way for the native P product.
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, xzr, x<native10>
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldr x<native10>, [x2, #80] // @slothy:reads=[batch_word10]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // Use Karatsuba again on adjacent radix-2^30 digits. ADDP adds the even and odd
    // digit in both half streams at once. Each 32-bit sum fits in 31 bits, so adding
    // the packed 64-bit elements keeps the two streams independent.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    // Within a paired column, EE sums even*even, OO sums odd*odd, and SS sums
    // (even+odd)*(even+odd). SS-EE-OO is the cross column. The two SUBs work modulo
    // 2^64 even if SS wraps, because the cross column has at most twelve terms and
    // 12*(2^30-1)^2 < 2^64.
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    // For each digit pair, carry the even column into the cross column with USRA #30,
    // pack the settled digits with SLI, and carry the cross column into OO. The
    // surviving OO joins the next pair's EE at the same weight.
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    // Begin the native P in parallel with those vector columns. Split each six-word
    // half sum again at bit 192. da and db are magnitudes of high-minus-low. Save the
    // borrow masks to recover the sign of their product during interpolation.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // First three-word native leaf, the low block product. Its bottom two words use a
    // second subtractive Karatsuba split. The two diagonal products and one signed
    // difference product recover the sum of the two cross terms. MUL and UMULH return
    // the low and high words of each multiplication.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Interpolate the native bit-192 split. The middle coefficient is native_low +
    // native_high - (u_hi-u_lo)*(v_hi-v_lo), where these pieces belong to the half
    // sums. EOR and the carry from CMP apply the sign to the magnitude. Add the
    // middle starting at product word 3 to finish P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // Interpolate the outer bit-320 split. product0..10 hold P. Subtract the full
    // SIMD diagonal L from lane 0 and H from lane 1. The remaining eleven-word value
    // is M = uL*vH + uH*vL.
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
    // Split M at word 5. Add its high words to H for upper = H + floor(M/Y). Add its
    // low five words starting at word 5 of L for lower = L + Y*(M mod Y). Keep the
    // carry in lower_block10. T still equals lower + Y^2*upper.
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
    // Scale lower by 17 as lower + (lower << 4). EXTR carries pieces of that left
    // shift between words. The next shift by 24 supplies the rest of K.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(C).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Cache the eleven words of F(C) as adjacent word pairs in v0-v5. v5 duplicates
    // the last word. The D zone reads this bank before reusing it.
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone0_end:

// Slot 0, imaginary diagonal D = a1*b1. Read the coefficients at byte +88. The
// previous zone left F(C) packed in v0-v5.
slothy_zone1_begin:
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[batch_word11,batch_word12]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[batch_word13,batch_word14]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[batch_word15,batch_word16]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[batch_word17,batch_word18]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[batch_word19,batch_word20]
    ldr x<native10>, [x1, #168] // @slothy:reads=[batch_word21]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[batch_word11,batch_word12]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[batch_word13,batch_word14]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[batch_word15,batch_word16]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[batch_word17,batch_word18]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[batch_word19,batch_word20]
    ldr x<native10>, [x2, #168] // @slothy:reads=[batch_word21]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(D).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Form S = bias - F(D), where bias = 2^32*p + W. The only nonzero bias words are
    // W-2^32 at word 0 and 17*2^56 at word 10. One subtract-with-borrow chain makes
    // the same complement available to both results.
    mov x<complement_low>, #0xffffffff00000000
    mov x<complement_top>, #0x1100000000000000
    subs x<fold0>, x<complement_low>, x<fold0>
    sbcs x<fold1>, xzr, x<fold1>
    sbcs x<fold2>, xzr, x<fold2>
    sbcs x<fold3>, xzr, x<fold3>
    sbcs x<fold4>, xzr, x<fold4>
    sbcs x<fold5>, xzr, x<fold5>
    sbcs x<fold6>, xzr, x<fold6>
    sbcs x<fold7>, xzr, x<fold7>
    sbcs x<fold8>, xzr, x<fold8>
    sbcs x<fold9>, xzr, x<fold9>
    sbc x<fold10>, x<complement_top>, x<fold10>
    umov x<cached0>, v0.d[0]
    // Set aside S-F(C) in v6-v11 for the future imaginary result. The bias keeps this
    // difference positive for every independent choice of input below 2p.
    subs x<sum_word>, x<fold0>, x<cached0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    sbcs x<sum_word>, x<fold1>, x<cached0>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    sbcs x<sum_word>, x<fold2>, x<cached0>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    sbcs x<sum_word>, x<fold3>, x<cached0>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    sbcs x<sum_word>, x<fold4>, x<cached0>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    sbcs x<sum_word>, x<fold5>, x<cached0>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    sbcs x<sum_word>, x<fold6>, x<cached0>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    sbcs x<sum_word>, x<fold7>, x<cached0>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    sbcs x<sum_word>, x<fold8>, x<cached0>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    sbcs x<sum_word>, x<fold9>, x<cached0>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    sbc x<sum_word>, x<fold10>, x<cached0>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    // In the scalar fold words form the real numerator F(C)+S. This second use of S
    // shares the entire preceding complement.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Divide the numerator W*q+r by W modulo p. Since W^(-1) = K*2^576 modulo p, add
    // K*r starting at quotient word 9. Split r into 40 low and 24 high bits to form
    // both words of K*r = (17*r)<<24. fold1..9 already occupy their final quotient
    // positions.
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    // The numerator's bias supplied one extra W, so this quotient carries +1. p+1
    // equals K in word 10 and zero below it. The top-word comparison seeds SBCS.
    // Carry clear subtracts one. Carry set subtracts p+1 via top_correction. Both
    // produce the unbiased canonical coefficient.
    cmp x<top>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<fold1>, x<fold1>, xzr
    sbcs x<fold2>, x<fold2>, xzr
    sbcs x<fold3>, x<fold3>, xzr
    sbcs x<fold4>, x<fold4>, xzr
    sbcs x<fold5>, x<fold5>, xzr
    sbcs x<fold6>, x<fold6>, xzr
    sbcs x<fold7>, x<fold7>, xzr
    sbcs x<fold8>, x<fold8>, xzr
    sbcs x<fold9>, x<fold9>, xzr
    sbcs x<fold10>, x<fold10>, xzr
    sbc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_correction>
    // Move S-F(C) to v0-v5 and pack the canonical real coefficient into v6-v11. Defer
    // its store until the E zone has read both full inputs for this slot.
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<fold1>
    ins v6.d[1], x<fold2>
    fmov d7, x<fold3>
    ins v7.d[1], x<fold4>
    fmov d8, x<fold5>
    ins v8.d[1], x<fold6>
    fmov d9, x<fold7>
    ins v9.d[1], x<fold8>
    fmov d10, x<fold9>
    ins v10.d[1], x<fold10>
    dup v11.2d, x<top>
slothy_zone1_end:

// Slot 0, sum product E = (a0+a1)*(b0+b1). v0-v5 hold S-F(C) for the imaginary result
// and v6-v11 hold the canonical real result pending its store.
slothy_zone2_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[batch_word11,batch_word12]
    // Add the two full coefficients before splitting each operand. Here native0..10
    // denote words of a0+a1, then of b0+b1. left_sum and right_sum later denote sums
    // of halves of those operands.
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[batch_word13,batch_word14]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[batch_word15,batch_word16]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[batch_word17,batch_word18]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[batch_word19,batch_word20]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[batch_word10]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[batch_word21]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[batch_word11,batch_word12]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[batch_word13,batch_word14]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[batch_word15,batch_word16]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[batch_word17,batch_word18]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[batch_word19,batch_word20]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[batch_word10]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[batch_word21]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // All the current slot's sum operands have now been read. Store the cached real
    // coefficient at out+0 before reusing v6-v11 for the two SIMD diagonals. v0-v5
    // still hold the imaginary correction.
    str q6, [x0, #0] // @slothy:writes=[batch_word0,batch_word1]
    str q7, [x0, #16] // @slothy:writes=[batch_word2,batch_word3]
    str q8, [x0, #32] // @slothy:writes=[batch_word4,batch_word5]
    str q9, [x0, #48] // @slothy:writes=[batch_word6,batch_word7]
    str q10, [x0, #64] // @slothy:writes=[batch_word8,batch_word9]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[batch_word10]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    mvni v<next_digit_mask>.4s, #192, lsl #24
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    // Begin the slot-1 handoff while interpolating slot 0. Decode the next b0 into
    // v12-v17. Its low and high windows are 40 bytes apart, matching the bit-320
    // split.
    ldr q<next_low_slice>, [x2, #176] // @slothy:reads=[batch_word22,batch_word23]
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    ldr q<next_high_slice>, [x2, #216] // @slothy:reads=[batch_word27,batch_word28]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v6.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v7.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    uzp1 v12.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    and v12.16b, v12.16b, v<next_digit_mask>.16b
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v6.d[1]
    uzp1 v13.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v7.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    and v13.16b, v13.16b, v<next_digit_mask>.16b
    umov x<upper_block8>, v8.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v9.d[1]
    ldr q<next_low_slice>, [x2, #191] // @slothy:reads=[batch_word23,batch_word24,batch_word25]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v10.d[1]
    ldr q<next_high_slice>, [x2, #231] // @slothy:reads=[batch_word28,batch_word29,batch_word30]
    sbc x<product10>, x<product10>, x<upper_block10>
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    uzp1 v14.4s, v<next_first>.4s, v<next_odd>.4s
    umov x<lower_block6>, v6.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v7.d[0]
    and v14.16b, v14.16b, v<next_digit_mask>.16b
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v8.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<lower_block9>, v9.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    uzp1 v15.4s, v<next_second>.4s, v<next_odd>.4s
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    and v15.16b, v15.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    ldr q<next_low_slice>, [x2, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    ldr q<next_high_slice>, [x2, #246] // @slothy:reads=[batch_word30,batch_word31,batch_word32]
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    ushr v<next_second>.2d, v<next_first>.2d, #60
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(E).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    uzp1 v16.4s, v<next_first>.4s, v<next_odd>.4s
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    and v16.16b, v16.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    uzp1 v17.4s, v<next_second>.4s, v<next_odd>.4s
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    mov x<next_low20>, #0xfffff
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    ins v<next_digit_mask>.s[0], w<next_low20>
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    ins v<next_digit_mask>.s[2], wzr
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    and v17.16b, v17.16b, v<next_digit_mask>.16b
    // Prepare slot 1's native half sums from its real operands. Pack six words of
    // a0's half sum into v6-v8 and six of b0's into v9-v11.
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr x<next_leaf_input10>, [x1, #256] // @slothy:reads=[batch_word32]
    adds x<next_leaf_a0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_a1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_a2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_a3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_a4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_a5>, xzr, x<next_leaf_input10>
    fmov d6, x<next_leaf_a0>
    ins v6.d[1], x<next_leaf_a1>
    fmov d7, x<next_leaf_a2>
    ins v7.d[1], x<next_leaf_a3>
    fmov d8, x<next_leaf_a4>
    ins v8.d[1], x<next_leaf_a5>
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x2, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr x<next_leaf_input10>, [x2, #256] // @slothy:reads=[batch_word32]
    adds x<next_leaf_b0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_b1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_b2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_b3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_b4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_b5>, xzr, x<next_leaf_input10>
    fmov d9, x<next_leaf_b0>
    ins v9.d[1], x<next_leaf_b1>
    fmov d10, x<next_leaf_b2>
    ins v10.d[1], x<next_leaf_b3>
    fmov d11, x<next_leaf_b4>
    ins v11.d[1], x<next_leaf_b5>
    umov x<cached0>, v0.d[0]
    // Read S-F(C) from v0-v5 and add F(E) across all eleven words. The result
    // represents the imaginary numerator with its positive bias.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    mvni v<next_digit_mask>.4s, #192, lsl #24
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    // Now the current imaginary sum has consumed its correction bank. Decode slot 1's
    // a0 into v0-v5 as this slot divides and stores its imaginary result.
    ldr q<next_low_slice>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    lsr x<top>, x<fold0>, #40
    ldr q<next_high_slice>, [x1, #216] // @slothy:reads=[batch_word27,batch_word28]
    add x<top>, x<top>, x<top>, lsl #4
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    add x<top>, x<top>, x<bottom>, lsr #40
    ushr v<next_second>.2d, v<next_first>.2d, #60
    lsl x<injection>, x<bottom>, #24
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adds x<fold10>, x<fold10>, x<injection>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    uzp1 v0.4s, v<next_first>.4s, v<next_odd>.4s
    adc x<top>, x<top>, xzr
    and v0.16b, v0.16b, v<next_digit_mask>.16b
    mov x<k>, #0x11000000
    ushr v<next_odd>.2d, v<next_second>.2d, #30

    uzp1 v1.4s, v<next_second>.4s, v<next_odd>.4s
    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    and v1.16b, v1.16b, v<next_digit_mask>.16b
    ldr q<next_low_slice>, [x1, #191] // @slothy:reads=[batch_word23,batch_word24,batch_word25]
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    ldr q<next_high_slice>, [x1, #231] // @slothy:reads=[batch_word28,batch_word29,batch_word30]
    csel x<top_correction>, x<k>, xzr, cs
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold1>, x<fold1>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<fold2>, x<fold2>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbcs x<fold3>, x<fold3>, xzr
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    sbcs x<fold4>, x<fold4>, xzr
    uzp1 v2.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<fold5>, x<fold5>, xzr
    and v2.16b, v2.16b, v<next_digit_mask>.16b
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    sbcs x<fold6>, x<fold6>, xzr
    uzp1 v3.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<fold7>, x<fold7>, xzr
    and v3.16b, v3.16b, v<next_digit_mask>.16b
    sbcs x<fold8>, x<fold8>, xzr
    ldr q<next_low_slice>, [x1, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    ldr q<next_high_slice>, [x1, #246] // @slothy:reads=[batch_word30,batch_word31,batch_word32]
    sbcs x<fold9>, x<fold9>, xzr
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold10>, x<fold10>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbc x<top>, x<top>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sub x<top>, x<top>, x<top_correction>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    stp x<fold1>, x<fold2>, [x0, #88] // @slothy:writes=[batch_word11,batch_word12]
    uzp1 v4.4s, v<next_first>.4s, v<next_odd>.4s
    stp x<fold3>, x<fold4>, [x0, #104] // @slothy:writes=[batch_word13,batch_word14]
    and v4.16b, v4.16b, v<next_digit_mask>.16b
    stp x<fold5>, x<fold6>, [x0, #120] // @slothy:writes=[batch_word15,batch_word16]
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    uzp1 v5.4s, v<next_second>.4s, v<next_odd>.4s
    stp x<fold7>, x<fold8>, [x0, #136] // @slothy:writes=[batch_word17,batch_word18]
    mov x<next_low20>, #0xfffff
    stp x<fold9>, x<fold10>, [x0, #152] // @slothy:writes=[batch_word19,batch_word20]
    ins v<next_digit_mask>.s[0], w<next_low20>
    str x<top>, [x0, #168] // @slothy:writes=[batch_word21]
    ins v<next_digit_mask>.s[2], wzr
    and v5.16b, v5.16b, v<next_digit_mask>.16b
// At the handoff to slot 1, v0-v5 and v12-v17 contain its two sets of six digit
// vectors. v6-v8 and v9-v11 hold the native half sums. The next C zone starts by
// unpacking those sums.
slothy_zone2_end:

// Slot 1, real diagonal C = a0*b0. The previous E zone handed over the already split
// real operands at byte +176. The folded C stays live for D and E.
slothy_zone3_begin:
    // Unpack the six-word half sums from v6-v8 and v9-v11 before ADDP reuses those
    // registers. The left digits in v0-v5 and right digits in v12-v17 can enter the
    // real diagonal immediately.
    umov x<left_sum0>, v6.d[0]
    umov x<left_sum1>, v6.d[1]
    umov x<left_sum2>, v7.d[0]
    umov x<left_sum3>, v7.d[1]
    umov x<left_sum4>, v8.d[0]
    umov x<left_sum5>, v8.d[1]
    umov x<right_sum0>, v9.d[0]
    umov x<right_sum1>, v9.d[1]
    umov x<right_sum2>, v10.d[0]
    umov x<right_sum3>, v10.d[1]
    umov x<right_sum4>, v11.d[0]
    umov x<right_sum5>, v11.d[1]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v0.2d, v1.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v2.2d, v3.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v4.2d, v5.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v0.2s, v12.2s
    umull2 v<odd_product0>.2d, v0.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v1.2s, v12.2s
    umull2 v<odd_product1>.2d, v1.4s, v12.4s
    umlal v<even_product>.2d, v0.2s, v13.2s
    umlal2 v<odd_product1>.2d, v0.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v2.2s, v12.2s
    umull2 v<odd_product0>.2d, v2.4s, v12.4s
    umlal v<even_product>.2d, v1.2s, v13.2s
    umlal2 v<odd_product0>.2d, v1.4s, v13.4s
    umlal v<even_product>.2d, v0.2s, v14.2s
    umlal2 v<odd_product0>.2d, v0.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v3.2s, v12.2s
    umull2 v<odd_product1>.2d, v3.4s, v12.4s
    umlal v<even_product>.2d, v2.2s, v13.2s
    umlal2 v<odd_product1>.2d, v2.4s, v13.4s
    umlal v<even_product>.2d, v1.2s, v14.2s
    umlal2 v<odd_product1>.2d, v1.4s, v14.4s
    umlal v<even_product>.2d, v0.2s, v15.2s
    umlal2 v<odd_product1>.2d, v0.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v4.2s, v12.2s
    umull2 v<odd_product0>.2d, v4.4s, v12.4s
    umlal v<even_product>.2d, v3.2s, v13.2s
    umlal2 v<odd_product0>.2d, v3.4s, v13.4s
    umlal v<even_product>.2d, v2.2s, v14.2s
    umlal2 v<odd_product0>.2d, v2.4s, v14.4s
    umlal v<even_product>.2d, v1.2s, v15.2s
    umlal2 v<odd_product0>.2d, v1.4s, v15.4s
    umlal v<even_product>.2d, v0.2s, v16.2s
    umlal2 v<odd_product0>.2d, v0.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v12.2s
    umull2 v12.2d, v5.4s, v12.4s
    umlal v<even_product>.2d, v4.2s, v13.2s
    umlal2 v12.2d, v4.4s, v13.4s
    umlal v<even_product>.2d, v3.2s, v14.2s
    umlal2 v12.2d, v3.4s, v14.4s
    umlal v<even_product>.2d, v2.2s, v15.2s
    umlal2 v12.2d, v2.4s, v15.4s
    umlal v<even_product>.2d, v1.2s, v16.2s
    umlal2 v12.2d, v1.4s, v16.4s
    umlal v<even_product>.2d, v0.2s, v17.2s
    umlal2 v12.2d, v0.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v13.2s
    umull2 v<odd_product0>.2d, v5.4s, v13.4s
    umlal v<even_product>.2d, v4.2s, v14.2s
    umlal2 v<odd_product0>.2d, v4.4s, v14.4s
    umlal v<even_product>.2d, v3.2s, v15.2s
    umlal2 v<odd_product0>.2d, v3.4s, v15.4s
    umlal v<even_product>.2d, v2.2s, v16.2s
    umlal2 v<odd_product0>.2d, v2.4s, v16.4s
    umlal v<even_product>.2d, v1.2s, v17.2s
    umlal2 v<odd_product0>.2d, v1.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v14.2s
    umull2 v<odd_product1>.2d, v5.4s, v14.4s
    umlal v<even_product>.2d, v4.2s, v15.2s
    umlal2 v<odd_product1>.2d, v4.4s, v15.4s
    umlal v<even_product>.2d, v3.2s, v16.2s
    umlal2 v<odd_product1>.2d, v3.4s, v16.4s
    umlal v<even_product>.2d, v2.2s, v17.2s
    umlal2 v<odd_product1>.2d, v2.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v15.2s
    umull2 v<odd_product0>.2d, v5.4s, v15.4s
    umlal v<even_product>.2d, v4.2s, v16.2s
    umlal2 v<odd_product0>.2d, v4.4s, v16.4s
    umlal v<even_product>.2d, v3.2s, v17.2s
    umlal2 v<odd_product0>.2d, v3.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v16.2s
    umull2 v<odd_product1>.2d, v5.4s, v16.4s
    umlal v<even_product>.2d, v4.2s, v17.2s
    umlal2 v<odd_product1>.2d, v4.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v17.2s
    umull2 v<odd_product0>.2d, v5.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(C).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Cache the eleven words of F(C) as adjacent word pairs in v0-v5. v5 duplicates
    // the last word. The D zone reads this bank before reusing it.
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone3_end:

// Slot 1, imaginary diagonal D = a1*b1. Read the coefficients at byte +264. The
// previous zone left F(C) packed in v0-v5.
slothy_zone4_begin:
    ldp x<native0>, x<native1>, [x1, #264] // @slothy:reads=[batch_word33,batch_word34]
    ldp x<native2>, x<native3>, [x1, #280] // @slothy:reads=[batch_word35,batch_word36]
    ldp x<native4>, x<native5>, [x1, #296] // @slothy:reads=[batch_word37,batch_word38]
    ldp x<native6>, x<native7>, [x1, #312] // @slothy:reads=[batch_word39,batch_word40]
    ldp x<native8>, x<native9>, [x1, #328] // @slothy:reads=[batch_word41,batch_word42]
    ldr x<native10>, [x1, #344] // @slothy:reads=[batch_word43]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<native0>, x<native1>, [x2, #264] // @slothy:reads=[batch_word33,batch_word34]
    ldp x<native2>, x<native3>, [x2, #280] // @slothy:reads=[batch_word35,batch_word36]
    ldp x<native4>, x<native5>, [x2, #296] // @slothy:reads=[batch_word37,batch_word38]
    ldp x<native6>, x<native7>, [x2, #312] // @slothy:reads=[batch_word39,batch_word40]
    ldp x<native8>, x<native9>, [x2, #328] // @slothy:reads=[batch_word41,batch_word42]
    ldr x<native10>, [x2, #344] // @slothy:reads=[batch_word43]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(D).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Reuse one subtraction of F(D) from 2^32*p+W for both outputs.
    mov x<complement_low>, #0xffffffff00000000
    mov x<complement_top>, #0x1100000000000000
    subs x<fold0>, x<complement_low>, x<fold0>
    sbcs x<fold1>, xzr, x<fold1>
    sbcs x<fold2>, xzr, x<fold2>
    sbcs x<fold3>, xzr, x<fold3>
    sbcs x<fold4>, xzr, x<fold4>
    sbcs x<fold5>, xzr, x<fold5>
    sbcs x<fold6>, xzr, x<fold6>
    sbcs x<fold7>, xzr, x<fold7>
    sbcs x<fold8>, xzr, x<fold8>
    sbcs x<fold9>, xzr, x<fold9>
    sbc x<fold10>, x<complement_top>, x<fold10>
    umov x<cached0>, v0.d[0]
    // Set aside S-F(C) in v6-v11 for the future imaginary result. The bias keeps this
    // difference positive for every independent choice of input below 2p.
    subs x<sum_word>, x<fold0>, x<cached0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    sbcs x<sum_word>, x<fold1>, x<cached0>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    sbcs x<sum_word>, x<fold2>, x<cached0>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    sbcs x<sum_word>, x<fold3>, x<cached0>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    sbcs x<sum_word>, x<fold4>, x<cached0>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    sbcs x<sum_word>, x<fold5>, x<cached0>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    sbcs x<sum_word>, x<fold6>, x<cached0>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    sbcs x<sum_word>, x<fold7>, x<cached0>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    sbcs x<sum_word>, x<fold8>, x<cached0>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    sbcs x<sum_word>, x<fold9>, x<cached0>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    sbc x<sum_word>, x<fold10>, x<cached0>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    // In the scalar fold words form the real numerator F(C)+S. This second use of S
    // shares the entire preceding complement.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<fold1>, x<fold1>, xzr
    sbcs x<fold2>, x<fold2>, xzr
    sbcs x<fold3>, x<fold3>, xzr
    sbcs x<fold4>, x<fold4>, xzr
    sbcs x<fold5>, x<fold5>, xzr
    sbcs x<fold6>, x<fold6>, xzr
    sbcs x<fold7>, x<fold7>, xzr
    sbcs x<fold8>, x<fold8>, xzr
    sbcs x<fold9>, x<fold9>, xzr
    sbcs x<fold10>, x<fold10>, xzr
    sbc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_correction>
    // Move S-F(C) to v0-v5 and pack the canonical real coefficient into v6-v11. Defer
    // its store until the E zone has read both full inputs for this slot.
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<fold1>
    ins v6.d[1], x<fold2>
    fmov d7, x<fold3>
    ins v7.d[1], x<fold4>
    fmov d8, x<fold5>
    ins v8.d[1], x<fold6>
    fmov d9, x<fold7>
    ins v9.d[1], x<fold8>
    fmov d10, x<fold9>
    ins v10.d[1], x<fold10>
    dup v11.2d, x<top>
slothy_zone4_end:

// Slot 1, sum product E = (a0+a1)*(b0+b1). v0-v5 hold S-F(C) for the imaginary result
// and v6-v11 hold the canonical real result pending its store.
slothy_zone5_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<block_b0>, x<block_b1>, [x1, #264] // @slothy:reads=[batch_word33,batch_word34]
    // Add the two full coefficients before splitting each operand. Here native0..10
    // denote words of a0+a1, then of b0+b1. left_sum and right_sum later denote sums
    // of halves of those operands.
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<block_b0>, x<block_b1>, [x1, #280] // @slothy:reads=[batch_word35,batch_word36]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<block_b0>, x<block_b1>, [x1, #296] // @slothy:reads=[batch_word37,batch_word38]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<block_b0>, x<block_b1>, [x1, #312] // @slothy:reads=[batch_word39,batch_word40]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<block_b0>, x<block_b1>, [x1, #328] // @slothy:reads=[batch_word41,batch_word42]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #256] // @slothy:reads=[batch_word32]
    ldr x<block_b0>, [x1, #344] // @slothy:reads=[batch_word43]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<block_a0>, x<block_a1>, [x2, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<block_b0>, x<block_b1>, [x2, #264] // @slothy:reads=[batch_word33,batch_word34]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<block_b0>, x<block_b1>, [x2, #280] // @slothy:reads=[batch_word35,batch_word36]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<block_b0>, x<block_b1>, [x2, #296] // @slothy:reads=[batch_word37,batch_word38]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<block_b0>, x<block_b1>, [x2, #312] // @slothy:reads=[batch_word39,batch_word40]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<block_b0>, x<block_b1>, [x2, #328] // @slothy:reads=[batch_word41,batch_word42]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #256] // @slothy:reads=[batch_word32]
    ldr x<block_b0>, [x2, #344] // @slothy:reads=[batch_word43]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // All the current slot's sum operands have now been read. Store the cached real
    // coefficient at out+176 before reusing v6-v11 for the two SIMD diagonals. v0-v5
    // still hold the imaginary correction.
    str q6, [x0, #176] // @slothy:writes=[batch_word22,batch_word23]
    str q7, [x0, #192] // @slothy:writes=[batch_word24,batch_word25]
    str q8, [x0, #208] // @slothy:writes=[batch_word26,batch_word27]
    str q9, [x0, #224] // @slothy:writes=[batch_word28,batch_word29]
    str q10, [x0, #240] // @slothy:writes=[batch_word30,batch_word31]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #256] // @slothy:writes=[batch_word32]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    mvni v<next_digit_mask>.4s, #192, lsl #24
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    // Begin the slot-2 handoff while interpolating slot 1. Decode the next b0 into
    // v12-v17. Its low and high windows are 40 bytes apart, matching the bit-320
    // split.
    ldr q<next_low_slice>, [x2, #352] // @slothy:reads=[batch_word44,batch_word45]
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    // Create a base at b+352 for the next slot's fixed unaligned windows. Their small
    // offsets are relative to this base.
    add x<slot2_2>, x2, #352
    ldr q<next_high_slice>, [x<slot2_2>, #40] // @slothy:reads=[batch_word49,batch_word50]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v6.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v7.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    uzp1 v12.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    and v12.16b, v12.16b, v<next_digit_mask>.16b
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v6.d[1]
    uzp1 v13.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v7.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    and v13.16b, v13.16b, v<next_digit_mask>.16b
    umov x<upper_block8>, v8.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v9.d[1]
    ldr q<next_low_slice>, [x<slot2_2>, #15] // @slothy:reads=[batch_word45,batch_word46,batch_word47]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v10.d[1]
    ldr q<next_high_slice>, [x<slot2_2>, #55] // @slothy:reads=[batch_word50,batch_word51,batch_word52]
    sbc x<product10>, x<product10>, x<upper_block10>
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    uzp1 v14.4s, v<next_first>.4s, v<next_odd>.4s
    umov x<lower_block6>, v6.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v7.d[0]
    and v14.16b, v14.16b, v<next_digit_mask>.16b
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v8.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<lower_block9>, v9.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    uzp1 v15.4s, v<next_second>.4s, v<next_odd>.4s
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    and v15.16b, v15.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    ldr q<next_low_slice>, [x<slot2_2>, #30] // @slothy:reads=[batch_word47,batch_word48,batch_word49]
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    ldr q<next_high_slice>, [x<slot2_2>, #70] // @slothy:reads=[batch_word52,batch_word53,batch_word54]
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    ushr v<next_second>.2d, v<next_first>.2d, #60
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(E).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    uzp1 v16.4s, v<next_first>.4s, v<next_odd>.4s
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    and v16.16b, v16.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    uzp1 v17.4s, v<next_second>.4s, v<next_odd>.4s
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    mov x<next_low20>, #0xfffff
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    ins v<next_digit_mask>.s[0], w<next_low20>
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    ins v<next_digit_mask>.s[2], wzr
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    and v17.16b, v17.16b, v<next_digit_mask>.16b
    // Prepare slot 2's native half sums from its real operands. Pack six words of
    // a0's half sum into v6-v8 and six of b0's into v9-v11.
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x1, #368] // @slothy:reads=[batch_word46,batch_word47]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x1, #384] // @slothy:reads=[batch_word48,batch_word49]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x1, #400] // @slothy:reads=[batch_word50,batch_word51]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x1, #416] // @slothy:reads=[batch_word52,batch_word53]
    ldr x<next_leaf_input10>, [x1, #432] // @slothy:reads=[batch_word54]
    adds x<next_leaf_a0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_a1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_a2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_a3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_a4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_a5>, xzr, x<next_leaf_input10>
    fmov d6, x<next_leaf_a0>
    ins v6.d[1], x<next_leaf_a1>
    fmov d7, x<next_leaf_a2>
    ins v7.d[1], x<next_leaf_a3>
    fmov d8, x<next_leaf_a4>
    ins v8.d[1], x<next_leaf_a5>
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x2, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x2, #368] // @slothy:reads=[batch_word46,batch_word47]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x2, #384] // @slothy:reads=[batch_word48,batch_word49]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x2, #400] // @slothy:reads=[batch_word50,batch_word51]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x2, #416] // @slothy:reads=[batch_word52,batch_word53]
    ldr x<next_leaf_input10>, [x2, #432] // @slothy:reads=[batch_word54]
    adds x<next_leaf_b0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_b1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_b2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_b3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_b4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_b5>, xzr, x<next_leaf_input10>
    fmov d9, x<next_leaf_b0>
    ins v9.d[1], x<next_leaf_b1>
    fmov d10, x<next_leaf_b2>
    ins v10.d[1], x<next_leaf_b3>
    fmov d11, x<next_leaf_b4>
    ins v11.d[1], x<next_leaf_b5>
    umov x<cached0>, v0.d[0]
    // Read S-F(C) from v0-v5 and add F(E) across all eleven words. The result
    // represents the imaginary numerator with its positive bias.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    mvni v<next_digit_mask>.4s, #192, lsl #24
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    // Now the current imaginary sum has consumed its correction bank. Decode slot 2's
    // a0 into v0-v5 as this slot divides and stores its imaginary result.
    ldr q<next_low_slice>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45]
    lsr x<top>, x<fold0>, #40
    add x<slot1_2>, x1, #352
    ldr q<next_high_slice>, [x<slot1_2>, #40] // @slothy:reads=[batch_word49,batch_word50]
    add x<top>, x<top>, x<top>, lsl #4
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    add x<top>, x<top>, x<bottom>, lsr #40
    ushr v<next_second>.2d, v<next_first>.2d, #60
    lsl x<injection>, x<bottom>, #24
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adds x<fold10>, x<fold10>, x<injection>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    uzp1 v0.4s, v<next_first>.4s, v<next_odd>.4s
    adc x<top>, x<top>, xzr
    and v0.16b, v0.16b, v<next_digit_mask>.16b
    mov x<k>, #0x11000000
    ushr v<next_odd>.2d, v<next_second>.2d, #30

    uzp1 v1.4s, v<next_second>.4s, v<next_odd>.4s
    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    and v1.16b, v1.16b, v<next_digit_mask>.16b
    ldr q<next_low_slice>, [x<slot1_2>, #15] // @slothy:reads=[batch_word45,batch_word46,batch_word47]
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    ldr q<next_high_slice>, [x<slot1_2>, #55] // @slothy:reads=[batch_word50,batch_word51,batch_word52]
    csel x<top_correction>, x<k>, xzr, cs
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold1>, x<fold1>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<fold2>, x<fold2>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbcs x<fold3>, x<fold3>, xzr
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    sbcs x<fold4>, x<fold4>, xzr
    uzp1 v2.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<fold5>, x<fold5>, xzr
    and v2.16b, v2.16b, v<next_digit_mask>.16b
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    sbcs x<fold6>, x<fold6>, xzr
    uzp1 v3.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<fold7>, x<fold7>, xzr
    and v3.16b, v3.16b, v<next_digit_mask>.16b
    sbcs x<fold8>, x<fold8>, xzr
    ldr q<next_low_slice>, [x<slot1_2>, #30] // @slothy:reads=[batch_word47,batch_word48,batch_word49]
    ldr q<next_high_slice>, [x<slot1_2>, #70] // @slothy:reads=[batch_word52,batch_word53,batch_word54]
    sbcs x<fold9>, x<fold9>, xzr
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold10>, x<fold10>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbc x<top>, x<top>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sub x<top>, x<top>, x<top_correction>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    stp x<fold1>, x<fold2>, [x0, #264] // @slothy:writes=[batch_word33,batch_word34]
    uzp1 v4.4s, v<next_first>.4s, v<next_odd>.4s
    stp x<fold3>, x<fold4>, [x0, #280] // @slothy:writes=[batch_word35,batch_word36]
    and v4.16b, v4.16b, v<next_digit_mask>.16b
    stp x<fold5>, x<fold6>, [x0, #296] // @slothy:writes=[batch_word37,batch_word38]
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    uzp1 v5.4s, v<next_second>.4s, v<next_odd>.4s
    stp x<fold7>, x<fold8>, [x0, #312] // @slothy:writes=[batch_word39,batch_word40]
    mov x<next_low20>, #0xfffff
    stp x<fold9>, x<fold10>, [x0, #328] // @slothy:writes=[batch_word41,batch_word42]
    ins v<next_digit_mask>.s[0], w<next_low20>
    str x<top>, [x0, #344] // @slothy:writes=[batch_word43]
    ins v<next_digit_mask>.s[2], wzr
    and v5.16b, v5.16b, v<next_digit_mask>.16b
// At the handoff to slot 2, v0-v5 and v12-v17 contain its two sets of six digit
// vectors. v6-v8 and v9-v11 hold the native half sums. The next C zone starts by
// unpacking those sums.
slothy_zone5_end:

// Slot 2, real diagonal C = a0*b0. The previous E zone handed over the already split
// real operands at byte +352. The folded C stays live for D and E.
slothy_zone6_begin:
    // Unpack the six-word half sums from v6-v8 and v9-v11 before ADDP reuses those
    // registers. The left digits in v0-v5 and right digits in v12-v17 can enter the
    // real diagonal immediately.
    umov x<left_sum0>, v6.d[0]
    umov x<left_sum1>, v6.d[1]
    umov x<left_sum2>, v7.d[0]
    umov x<left_sum3>, v7.d[1]
    umov x<left_sum4>, v8.d[0]
    umov x<left_sum5>, v8.d[1]
    umov x<right_sum0>, v9.d[0]
    umov x<right_sum1>, v9.d[1]
    umov x<right_sum2>, v10.d[0]
    umov x<right_sum3>, v10.d[1]
    umov x<right_sum4>, v11.d[0]
    umov x<right_sum5>, v11.d[1]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v0.2d, v1.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v2.2d, v3.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v4.2d, v5.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v0.2s, v12.2s
    umull2 v<odd_product0>.2d, v0.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v1.2s, v12.2s
    umull2 v<odd_product1>.2d, v1.4s, v12.4s
    umlal v<even_product>.2d, v0.2s, v13.2s
    umlal2 v<odd_product1>.2d, v0.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v2.2s, v12.2s
    umull2 v<odd_product0>.2d, v2.4s, v12.4s
    umlal v<even_product>.2d, v1.2s, v13.2s
    umlal2 v<odd_product0>.2d, v1.4s, v13.4s
    umlal v<even_product>.2d, v0.2s, v14.2s
    umlal2 v<odd_product0>.2d, v0.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v3.2s, v12.2s
    umull2 v<odd_product1>.2d, v3.4s, v12.4s
    umlal v<even_product>.2d, v2.2s, v13.2s
    umlal2 v<odd_product1>.2d, v2.4s, v13.4s
    umlal v<even_product>.2d, v1.2s, v14.2s
    umlal2 v<odd_product1>.2d, v1.4s, v14.4s
    umlal v<even_product>.2d, v0.2s, v15.2s
    umlal2 v<odd_product1>.2d, v0.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v4.2s, v12.2s
    umull2 v<odd_product0>.2d, v4.4s, v12.4s
    umlal v<even_product>.2d, v3.2s, v13.2s
    umlal2 v<odd_product0>.2d, v3.4s, v13.4s
    umlal v<even_product>.2d, v2.2s, v14.2s
    umlal2 v<odd_product0>.2d, v2.4s, v14.4s
    umlal v<even_product>.2d, v1.2s, v15.2s
    umlal2 v<odd_product0>.2d, v1.4s, v15.4s
    umlal v<even_product>.2d, v0.2s, v16.2s
    umlal2 v<odd_product0>.2d, v0.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v12.2s
    umull2 v12.2d, v5.4s, v12.4s
    umlal v<even_product>.2d, v4.2s, v13.2s
    umlal2 v12.2d, v4.4s, v13.4s
    umlal v<even_product>.2d, v3.2s, v14.2s
    umlal2 v12.2d, v3.4s, v14.4s
    umlal v<even_product>.2d, v2.2s, v15.2s
    umlal2 v12.2d, v2.4s, v15.4s
    umlal v<even_product>.2d, v1.2s, v16.2s
    umlal2 v12.2d, v1.4s, v16.4s
    umlal v<even_product>.2d, v0.2s, v17.2s
    umlal2 v12.2d, v0.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v13.2s
    umull2 v<odd_product0>.2d, v5.4s, v13.4s
    umlal v<even_product>.2d, v4.2s, v14.2s
    umlal2 v<odd_product0>.2d, v4.4s, v14.4s
    umlal v<even_product>.2d, v3.2s, v15.2s
    umlal2 v<odd_product0>.2d, v3.4s, v15.4s
    umlal v<even_product>.2d, v2.2s, v16.2s
    umlal2 v<odd_product0>.2d, v2.4s, v16.4s
    umlal v<even_product>.2d, v1.2s, v17.2s
    umlal2 v<odd_product0>.2d, v1.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v14.2s
    umull2 v<odd_product1>.2d, v5.4s, v14.4s
    umlal v<even_product>.2d, v4.2s, v15.2s
    umlal2 v<odd_product1>.2d, v4.4s, v15.4s
    umlal v<even_product>.2d, v3.2s, v16.2s
    umlal2 v<odd_product1>.2d, v3.4s, v16.4s
    umlal v<even_product>.2d, v2.2s, v17.2s
    umlal2 v<odd_product1>.2d, v2.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v15.2s
    umull2 v<odd_product0>.2d, v5.4s, v15.4s
    umlal v<even_product>.2d, v4.2s, v16.2s
    umlal2 v<odd_product0>.2d, v4.4s, v16.4s
    umlal v<even_product>.2d, v3.2s, v17.2s
    umlal2 v<odd_product0>.2d, v3.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v16.2s
    umull2 v<odd_product1>.2d, v5.4s, v16.4s
    umlal v<even_product>.2d, v4.2s, v17.2s
    umlal2 v<odd_product1>.2d, v4.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v17.2s
    umull2 v<odd_product0>.2d, v5.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(C).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Cache the eleven words of F(C) as adjacent word pairs in v0-v5. v5 duplicates
    // the last word. The D zone reads this bank before reusing it.
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone6_end:

// Slot 2, imaginary diagonal D = a1*b1. Read the coefficients at byte +440. The
// previous zone left F(C) packed in v0-v5.
slothy_zone7_begin:
    ldp x<native0>, x<native1>, [x1, #440] // @slothy:reads=[batch_word55,batch_word56]
    ldp x<native2>, x<native3>, [x1, #456] // @slothy:reads=[batch_word57,batch_word58]
    ldp x<native4>, x<native5>, [x1, #472] // @slothy:reads=[batch_word59,batch_word60]
    ldp x<native6>, x<native7>, [x1, #488] // @slothy:reads=[batch_word61,batch_word62]
    ldp x<native8>, x<native9>, [x1, #504] // @slothy:reads=[batch_word63,batch_word64]
    ldr x<native10>, [x1, #520] // @slothy:reads=[batch_word65]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<native0>, x<native1>, [x2, #440] // @slothy:reads=[batch_word55,batch_word56]
    ldp x<native2>, x<native3>, [x2, #456] // @slothy:reads=[batch_word57,batch_word58]
    ldp x<native4>, x<native5>, [x2, #472] // @slothy:reads=[batch_word59,batch_word60]
    ldp x<native6>, x<native7>, [x2, #488] // @slothy:reads=[batch_word61,batch_word62]
    ldp x<native8>, x<native9>, [x2, #504] // @slothy:reads=[batch_word63,batch_word64]
    ldr x<native10>, [x2, #520] // @slothy:reads=[batch_word65]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(D).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Reuse one subtraction of F(D) from 2^32*p+W for both outputs.
    mov x<complement_low>, #0xffffffff00000000
    mov x<complement_top>, #0x1100000000000000
    subs x<fold0>, x<complement_low>, x<fold0>
    sbcs x<fold1>, xzr, x<fold1>
    sbcs x<fold2>, xzr, x<fold2>
    sbcs x<fold3>, xzr, x<fold3>
    sbcs x<fold4>, xzr, x<fold4>
    sbcs x<fold5>, xzr, x<fold5>
    sbcs x<fold6>, xzr, x<fold6>
    sbcs x<fold7>, xzr, x<fold7>
    sbcs x<fold8>, xzr, x<fold8>
    sbcs x<fold9>, xzr, x<fold9>
    sbc x<fold10>, x<complement_top>, x<fold10>
    umov x<cached0>, v0.d[0]
    // Set aside S-F(C) in v6-v11 for the future imaginary result. The bias keeps this
    // difference positive for every independent choice of input below 2p.
    subs x<sum_word>, x<fold0>, x<cached0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    sbcs x<sum_word>, x<fold1>, x<cached0>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    sbcs x<sum_word>, x<fold2>, x<cached0>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    sbcs x<sum_word>, x<fold3>, x<cached0>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    sbcs x<sum_word>, x<fold4>, x<cached0>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    sbcs x<sum_word>, x<fold5>, x<cached0>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    sbcs x<sum_word>, x<fold6>, x<cached0>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    sbcs x<sum_word>, x<fold7>, x<cached0>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    sbcs x<sum_word>, x<fold8>, x<cached0>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    sbcs x<sum_word>, x<fold9>, x<cached0>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    sbc x<sum_word>, x<fold10>, x<cached0>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    // In the scalar fold words form the real numerator F(C)+S. This second use of S
    // shares the entire preceding complement.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<fold1>, x<fold1>, xzr
    sbcs x<fold2>, x<fold2>, xzr
    sbcs x<fold3>, x<fold3>, xzr
    sbcs x<fold4>, x<fold4>, xzr
    sbcs x<fold5>, x<fold5>, xzr
    sbcs x<fold6>, x<fold6>, xzr
    sbcs x<fold7>, x<fold7>, xzr
    sbcs x<fold8>, x<fold8>, xzr
    sbcs x<fold9>, x<fold9>, xzr
    sbcs x<fold10>, x<fold10>, xzr
    sbc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_correction>
    // Move S-F(C) to v0-v5 and pack the canonical real coefficient into v6-v11. Defer
    // its store until the E zone has read both full inputs for this slot.
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<fold1>
    ins v6.d[1], x<fold2>
    fmov d7, x<fold3>
    ins v7.d[1], x<fold4>
    fmov d8, x<fold5>
    ins v8.d[1], x<fold6>
    fmov d9, x<fold7>
    ins v9.d[1], x<fold8>
    fmov d10, x<fold9>
    ins v10.d[1], x<fold10>
    dup v11.2d, x<top>
slothy_zone7_end:

// Slot 2, sum product E = (a0+a1)*(b0+b1). v0-v5 hold S-F(C) for the imaginary result
// and v6-v11 hold the canonical real result pending its store.
slothy_zone8_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<block_b0>, x<block_b1>, [x1, #440] // @slothy:reads=[batch_word55,batch_word56]
    // Add the two full coefficients before splitting each operand. Here native0..10
    // denote words of a0+a1, then of b0+b1. left_sum and right_sum later denote sums
    // of halves of those operands.
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #368] // @slothy:reads=[batch_word46,batch_word47]
    ldp x<block_b0>, x<block_b1>, [x1, #456] // @slothy:reads=[batch_word57,batch_word58]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #384] // @slothy:reads=[batch_word48,batch_word49]
    ldp x<block_b0>, x<block_b1>, [x1, #472] // @slothy:reads=[batch_word59,batch_word60]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #400] // @slothy:reads=[batch_word50,batch_word51]
    ldp x<block_b0>, x<block_b1>, [x1, #488] // @slothy:reads=[batch_word61,batch_word62]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #416] // @slothy:reads=[batch_word52,batch_word53]
    ldp x<block_b0>, x<block_b1>, [x1, #504] // @slothy:reads=[batch_word63,batch_word64]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #432] // @slothy:reads=[batch_word54]
    ldr x<block_b0>, [x1, #520] // @slothy:reads=[batch_word65]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldp x<block_a0>, x<block_a1>, [x2, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<block_b0>, x<block_b1>, [x2, #440] // @slothy:reads=[batch_word55,batch_word56]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #368] // @slothy:reads=[batch_word46,batch_word47]
    ldp x<block_b0>, x<block_b1>, [x2, #456] // @slothy:reads=[batch_word57,batch_word58]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #384] // @slothy:reads=[batch_word48,batch_word49]
    ldp x<block_b0>, x<block_b1>, [x2, #472] // @slothy:reads=[batch_word59,batch_word60]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #400] // @slothy:reads=[batch_word50,batch_word51]
    ldp x<block_b0>, x<block_b1>, [x2, #488] // @slothy:reads=[batch_word61,batch_word62]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #416] // @slothy:reads=[batch_word52,batch_word53]
    ldp x<block_b0>, x<block_b1>, [x2, #504] // @slothy:reads=[batch_word63,batch_word64]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #432] // @slothy:reads=[batch_word54]
    ldr x<block_b0>, [x2, #520] // @slothy:reads=[batch_word65]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // All the current slot's sum operands have now been read. Store the cached real
    // coefficient at out+352 before reusing v6-v11 for the two SIMD diagonals. v0-v5
    // still hold the imaginary correction.
    str q6, [x0, #352] // @slothy:writes=[batch_word44,batch_word45]
    str q7, [x0, #368] // @slothy:writes=[batch_word46,batch_word47]
    str q8, [x0, #384] // @slothy:writes=[batch_word48,batch_word49]
    str q9, [x0, #400] // @slothy:writes=[batch_word50,batch_word51]
    str q10, [x0, #416] // @slothy:writes=[batch_word52,batch_word53]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #432] // @slothy:writes=[batch_word54]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    mvni v<next_digit_mask>.4s, #192, lsl #24
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    // Begin the slot-3 handoff while interpolating slot 2. Decode the next b0 into
    // v12-v17. Its low and high windows are 40 bytes apart, matching the bit-320
    // split.
    ldr q<next_low_slice>, [x2, #528] // @slothy:reads=[batch_word66,batch_word67]
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    // Create a base at b+528 for the next slot's fixed unaligned windows. Their small
    // offsets are relative to this base.
    add x<slot2_3>, x2, #528
    ldr q<next_high_slice>, [x<slot2_3>, #40] // @slothy:reads=[batch_word71,batch_word72]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v6.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    umov x<diagonal>, v7.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    uzp1 v12.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    and v12.16b, v12.16b, v<next_digit_mask>.16b
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v6.d[1]
    uzp1 v13.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v7.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    and v13.16b, v13.16b, v<next_digit_mask>.16b
    umov x<upper_block8>, v8.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v9.d[1]
    ldr q<next_low_slice>, [x<slot2_3>, #15] // @slothy:reads=[batch_word67,batch_word68,batch_word69]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v10.d[1]
    ldr q<next_high_slice>, [x<slot2_3>, #55] // @slothy:reads=[batch_word72,batch_word73,batch_word74]
    sbc x<product10>, x<product10>, x<upper_block10>
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    uzp1 v14.4s, v<next_first>.4s, v<next_odd>.4s
    umov x<lower_block6>, v6.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v7.d[0]
    and v14.16b, v14.16b, v<next_digit_mask>.16b
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v8.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    umov x<lower_block9>, v9.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    uzp1 v15.4s, v<next_second>.4s, v<next_odd>.4s
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    and v15.16b, v15.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    ldr q<next_low_slice>, [x<slot2_3>, #30] // @slothy:reads=[batch_word69,batch_word70,batch_word71]
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    ldr q<next_high_slice>, [x<slot2_3>, #70] // @slothy:reads=[batch_word74,batch_word75,batch_word76]
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    ushr v<next_second>.2d, v<next_first>.2d, #60
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(E).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    uzp1 v16.4s, v<next_first>.4s, v<next_odd>.4s
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    and v16.16b, v16.16b, v<next_digit_mask>.16b
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    uzp1 v17.4s, v<next_second>.4s, v<next_odd>.4s
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    mov x<next_low20>, #0xfffff
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    ins v<next_digit_mask>.s[0], w<next_low20>
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    ins v<next_digit_mask>.s[2], wzr
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    and v17.16b, v17.16b, v<next_digit_mask>.16b
    // Prepare slot 3's native half sums from its real operands. Pack six words of
    // a0's half sum into v6-v8 and six of b0's into v9-v11.
    ldr x<next_leaf_input0>, [x1, #528] // @slothy:reads=[batch_word66]
    ldr x<next_leaf_input1>, [x1, #536] // @slothy:reads=[batch_word67]
    ldr x<next_leaf_input2>, [x1, #544] // @slothy:reads=[batch_word68]
    ldr x<next_leaf_input3>, [x1, #552] // @slothy:reads=[batch_word69]
    ldr x<next_leaf_input4>, [x1, #560] // @slothy:reads=[batch_word70]
    ldr x<next_leaf_input5>, [x1, #568] // @slothy:reads=[batch_word71]
    ldr x<next_leaf_input6>, [x1, #576] // @slothy:reads=[batch_word72]
    ldr x<next_leaf_input7>, [x1, #584] // @slothy:reads=[batch_word73]
    ldr x<next_leaf_input8>, [x1, #592] // @slothy:reads=[batch_word74]
    ldr x<next_leaf_input9>, [x1, #600] // @slothy:reads=[batch_word75]
    ldr x<next_leaf_input10>, [x1, #608] // @slothy:reads=[batch_word76]
    adds x<next_leaf_a0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_a1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_a2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_a3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_a4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_a5>, xzr, x<next_leaf_input10>
    fmov d6, x<next_leaf_a0>
    ins v6.d[1], x<next_leaf_a1>
    fmov d7, x<next_leaf_a2>
    ins v7.d[1], x<next_leaf_a3>
    fmov d8, x<next_leaf_a4>
    ins v8.d[1], x<next_leaf_a5>
    ldr x<next_leaf_input0>, [x2, #528] // @slothy:reads=[batch_word66]
    ldr x<next_leaf_input1>, [x2, #536] // @slothy:reads=[batch_word67]
    ldr x<next_leaf_input2>, [x2, #544] // @slothy:reads=[batch_word68]
    ldr x<next_leaf_input3>, [x2, #552] // @slothy:reads=[batch_word69]
    ldr x<next_leaf_input4>, [x2, #560] // @slothy:reads=[batch_word70]
    ldr x<next_leaf_input5>, [x2, #568] // @slothy:reads=[batch_word71]
    ldr x<next_leaf_input6>, [x2, #576] // @slothy:reads=[batch_word72]
    ldr x<next_leaf_input7>, [x2, #584] // @slothy:reads=[batch_word73]
    ldr x<next_leaf_input8>, [x2, #592] // @slothy:reads=[batch_word74]
    ldr x<next_leaf_input9>, [x2, #600] // @slothy:reads=[batch_word75]
    ldr x<next_leaf_input10>, [x2, #608] // @slothy:reads=[batch_word76]
    adds x<next_leaf_b0>, x<next_leaf_input0>, x<next_leaf_input5>
    adcs x<next_leaf_b1>, x<next_leaf_input1>, x<next_leaf_input6>
    adcs x<next_leaf_b2>, x<next_leaf_input2>, x<next_leaf_input7>
    adcs x<next_leaf_b3>, x<next_leaf_input3>, x<next_leaf_input8>
    adcs x<next_leaf_b4>, x<next_leaf_input4>, x<next_leaf_input9>
    adc x<next_leaf_b5>, xzr, x<next_leaf_input10>
    fmov d9, x<next_leaf_b0>
    ins v9.d[1], x<next_leaf_b1>
    fmov d10, x<next_leaf_b2>
    ins v10.d[1], x<next_leaf_b3>
    fmov d11, x<next_leaf_b4>
    ins v11.d[1], x<next_leaf_b5>
    umov x<cached0>, v0.d[0]
    // Read S-F(C) from v0-v5 and add F(E) across all eleven words. The result
    // represents the imaginary numerator with its positive bias.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    mvni v<next_digit_mask>.4s, #192, lsl #24
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    // Now the current imaginary sum has consumed its correction bank. Decode slot 3's
    // a0 into v0-v5 as this slot divides and stores its imaginary result.
    ldr q<next_low_slice>, [x1, #528] // @slothy:reads=[batch_word66,batch_word67]
    lsr x<top>, x<fold0>, #40
    add x<slot1_3>, x1, #528
    ldr q<next_high_slice>, [x<slot1_3>, #40] // @slothy:reads=[batch_word71,batch_word72]
    add x<top>, x<top>, x<top>, lsl #4
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    add x<top>, x<top>, x<bottom>, lsr #40
    ushr v<next_second>.2d, v<next_first>.2d, #60
    lsl x<injection>, x<bottom>, #24
    sli v<next_second>.2d, v<next_upper>.2d, #4
    adds x<fold10>, x<fold10>, x<injection>
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    uzp1 v0.4s, v<next_first>.4s, v<next_odd>.4s
    adc x<top>, x<top>, xzr
    and v0.16b, v0.16b, v<next_digit_mask>.16b
    mov x<k>, #0x11000000
    ushr v<next_odd>.2d, v<next_second>.2d, #30

    uzp1 v1.4s, v<next_second>.4s, v<next_odd>.4s
    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    and v1.16b, v1.16b, v<next_digit_mask>.16b
    ldr q<next_low_slice>, [x<slot1_3>, #15] // @slothy:reads=[batch_word67,batch_word68,batch_word69]
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    ldr q<next_high_slice>, [x<slot1_3>, #55] // @slothy:reads=[batch_word72,batch_word73,batch_word74]
    csel x<top_correction>, x<k>, xzr, cs
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold1>, x<fold1>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sbcs x<fold2>, x<fold2>, xzr
    sli v<next_second>.2d, v<next_upper>.2d, #4
    sbcs x<fold3>, x<fold3>, xzr
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    sbcs x<fold4>, x<fold4>, xzr
    uzp1 v2.4s, v<next_first>.4s, v<next_odd>.4s
    sbcs x<fold5>, x<fold5>, xzr
    and v2.16b, v2.16b, v<next_digit_mask>.16b
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    sbcs x<fold6>, x<fold6>, xzr
    uzp1 v3.4s, v<next_second>.4s, v<next_odd>.4s
    sbcs x<fold7>, x<fold7>, xzr
    and v3.16b, v3.16b, v<next_digit_mask>.16b
    sbcs x<fold8>, x<fold8>, xzr
    ldr q<next_low_slice>, [x<slot1_3>, #30] // @slothy:reads=[batch_word69,batch_word70,batch_word71]
    ldr q<next_high_slice>, [x<slot1_3>, #70] // @slothy:reads=[batch_word74,batch_word75,batch_word76]
    sbcs x<fold9>, x<fold9>, xzr
    zip1 v<next_first>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbcs x<fold10>, x<fold10>, xzr
    zip2 v<next_upper>.2d, v<next_low_slice>.2d, v<next_high_slice>.2d
    sbc x<top>, x<top>, xzr
    ushr v<next_second>.2d, v<next_first>.2d, #60
    sub x<top>, x<top>, x<top_correction>
    sli v<next_second>.2d, v<next_upper>.2d, #4
    ushr v<next_odd>.2d, v<next_first>.2d, #30
    stp x<fold1>, x<fold2>, [x0, #440] // @slothy:writes=[batch_word55,batch_word56]
    uzp1 v4.4s, v<next_first>.4s, v<next_odd>.4s
    stp x<fold3>, x<fold4>, [x0, #456] // @slothy:writes=[batch_word57,batch_word58]
    and v4.16b, v4.16b, v<next_digit_mask>.16b
    stp x<fold5>, x<fold6>, [x0, #472] // @slothy:writes=[batch_word59,batch_word60]
    ushr v<next_odd>.2d, v<next_second>.2d, #30
    uzp1 v5.4s, v<next_second>.4s, v<next_odd>.4s
    stp x<fold7>, x<fold8>, [x0, #488] // @slothy:writes=[batch_word61,batch_word62]
    mov x<next_low20>, #0xfffff
    stp x<fold9>, x<fold10>, [x0, #504] // @slothy:writes=[batch_word63,batch_word64]
    ins v<next_digit_mask>.s[0], w<next_low20>
    str x<top>, [x0, #520] // @slothy:writes=[batch_word65]
    ins v<next_digit_mask>.s[2], wzr
    and v5.16b, v5.16b, v<next_digit_mask>.16b
// At the handoff to slot 3, v0-v5 and v12-v17 contain its two sets of six digit
// vectors. v6-v8 and v9-v11 hold the native half sums. The next C zone starts by
// unpacking those sums.
slothy_zone8_end:

// Slot 3, real diagonal C = a0*b0. The previous E zone handed over the already split
// real operands at byte +528. The folded C stays live for D and E.
slothy_zone9_begin:
    // Unpack the six-word half sums from v6-v8 and v9-v11 before ADDP reuses those
    // registers. The left digits in v0-v5 and right digits in v12-v17 can enter the
    // real diagonal immediately.
    umov x<left_sum0>, v6.d[0]
    umov x<left_sum1>, v6.d[1]
    umov x<left_sum2>, v7.d[0]
    umov x<left_sum3>, v7.d[1]
    umov x<left_sum4>, v8.d[0]
    umov x<left_sum5>, v8.d[1]
    umov x<right_sum0>, v9.d[0]
    umov x<right_sum1>, v9.d[1]
    umov x<right_sum2>, v10.d[0]
    umov x<right_sum3>, v10.d[1]
    umov x<right_sum4>, v11.d[0]
    umov x<right_sum5>, v11.d[1]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v0.2d, v1.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v2.2d, v3.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v4.2d, v5.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v0.2s, v12.2s
    umull2 v<odd_product0>.2d, v0.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v1.2s, v12.2s
    umull2 v<odd_product1>.2d, v1.4s, v12.4s
    umlal v<even_product>.2d, v0.2s, v13.2s
    umlal2 v<odd_product1>.2d, v0.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v2.2s, v12.2s
    umull2 v<odd_product0>.2d, v2.4s, v12.4s
    umlal v<even_product>.2d, v1.2s, v13.2s
    umlal2 v<odd_product0>.2d, v1.4s, v13.4s
    umlal v<even_product>.2d, v0.2s, v14.2s
    umlal2 v<odd_product0>.2d, v0.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v3.2s, v12.2s
    umull2 v<odd_product1>.2d, v3.4s, v12.4s
    umlal v<even_product>.2d, v2.2s, v13.2s
    umlal2 v<odd_product1>.2d, v2.4s, v13.4s
    umlal v<even_product>.2d, v1.2s, v14.2s
    umlal2 v<odd_product1>.2d, v1.4s, v14.4s
    umlal v<even_product>.2d, v0.2s, v15.2s
    umlal2 v<odd_product1>.2d, v0.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v4.2s, v12.2s
    umull2 v<odd_product0>.2d, v4.4s, v12.4s
    umlal v<even_product>.2d, v3.2s, v13.2s
    umlal2 v<odd_product0>.2d, v3.4s, v13.4s
    umlal v<even_product>.2d, v2.2s, v14.2s
    umlal2 v<odd_product0>.2d, v2.4s, v14.4s
    umlal v<even_product>.2d, v1.2s, v15.2s
    umlal2 v<odd_product0>.2d, v1.4s, v15.4s
    umlal v<even_product>.2d, v0.2s, v16.2s
    umlal2 v<odd_product0>.2d, v0.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v12.2s
    umull2 v12.2d, v5.4s, v12.4s
    umlal v<even_product>.2d, v4.2s, v13.2s
    umlal2 v12.2d, v4.4s, v13.4s
    umlal v<even_product>.2d, v3.2s, v14.2s
    umlal2 v12.2d, v3.4s, v14.4s
    umlal v<even_product>.2d, v2.2s, v15.2s
    umlal2 v12.2d, v2.4s, v15.4s
    umlal v<even_product>.2d, v1.2s, v16.2s
    umlal2 v12.2d, v1.4s, v16.4s
    umlal v<even_product>.2d, v0.2s, v17.2s
    umlal2 v12.2d, v0.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v13.2s
    umull2 v<odd_product0>.2d, v5.4s, v13.4s
    umlal v<even_product>.2d, v4.2s, v14.2s
    umlal2 v<odd_product0>.2d, v4.4s, v14.4s
    umlal v<even_product>.2d, v3.2s, v15.2s
    umlal2 v<odd_product0>.2d, v3.4s, v15.4s
    umlal v<even_product>.2d, v2.2s, v16.2s
    umlal2 v<odd_product0>.2d, v2.4s, v16.4s
    umlal v<even_product>.2d, v1.2s, v17.2s
    umlal2 v<odd_product0>.2d, v1.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v14.2s
    umull2 v<odd_product1>.2d, v5.4s, v14.4s
    umlal v<even_product>.2d, v4.2s, v15.2s
    umlal2 v<odd_product1>.2d, v4.4s, v15.4s
    umlal v<even_product>.2d, v3.2s, v16.2s
    umlal2 v<odd_product1>.2d, v3.4s, v16.4s
    umlal v<even_product>.2d, v2.2s, v17.2s
    umlal2 v<odd_product1>.2d, v2.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v15.2s
    umull2 v<odd_product0>.2d, v5.4s, v15.4s
    umlal v<even_product>.2d, v4.2s, v16.2s
    umlal2 v<odd_product0>.2d, v4.4s, v16.4s
    umlal v<even_product>.2d, v3.2s, v17.2s
    umlal2 v<odd_product0>.2d, v3.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v5.2s, v16.2s
    umull2 v<odd_product1>.2d, v5.4s, v16.4s
    umlal v<even_product>.2d, v4.2s, v17.2s
    umlal2 v<odd_product1>.2d, v4.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v5.2s, v17.2s
    umull2 v<odd_product0>.2d, v5.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(C).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Cache the eleven words of F(C) as adjacent word pairs in v0-v5. v5 duplicates
    // the last word. The D zone reads this bank before reusing it.
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone9_end:

// Slot 3, imaginary diagonal D = a1*b1. Read the coefficients at byte +616. The
// previous zone left F(C) packed in v0-v5.
slothy_zone10_begin:
    ldr x<native0>, [x1, #616] // @slothy:reads=[batch_word77]
    ldr x<native1>, [x1, #624] // @slothy:reads=[batch_word78]
    ldr x<native2>, [x1, #632] // @slothy:reads=[batch_word79]
    ldr x<native3>, [x1, #640] // @slothy:reads=[batch_word80]
    ldr x<native4>, [x1, #648] // @slothy:reads=[batch_word81]
    ldr x<native5>, [x1, #656] // @slothy:reads=[batch_word82]
    ldr x<native6>, [x1, #664] // @slothy:reads=[batch_word83]
    ldr x<native7>, [x1, #672] // @slothy:reads=[batch_word84]
    ldr x<native8>, [x1, #680] // @slothy:reads=[batch_word85]
    ldr x<native9>, [x1, #688] // @slothy:reads=[batch_word86]
    ldr x<native10>, [x1, #696] // @slothy:reads=[batch_word87]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldr x<native0>, [x2, #616] // @slothy:reads=[batch_word77]
    ldr x<native1>, [x2, #624] // @slothy:reads=[batch_word78]
    ldr x<native2>, [x2, #632] // @slothy:reads=[batch_word79]
    ldr x<native3>, [x2, #640] // @slothy:reads=[batch_word80]
    ldr x<native4>, [x2, #648] // @slothy:reads=[batch_word81]
    ldr x<native5>, [x2, #656] // @slothy:reads=[batch_word82]
    ldr x<native6>, [x2, #664] // @slothy:reads=[batch_word83]
    ldr x<native7>, [x2, #672] // @slothy:reads=[batch_word84]
    ldr x<native8>, [x2, #680] // @slothy:reads=[batch_word85]
    ldr x<native9>, [x2, #688] // @slothy:reads=[batch_word86]
    ldr x<native10>, [x2, #696] // @slothy:reads=[batch_word87]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(D).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    // Reuse one subtraction of F(D) from 2^32*p+W for both outputs.
    mov x<complement_low>, #0xffffffff00000000
    mov x<complement_top>, #0x1100000000000000
    subs x<fold0>, x<complement_low>, x<fold0>
    sbcs x<fold1>, xzr, x<fold1>
    sbcs x<fold2>, xzr, x<fold2>
    sbcs x<fold3>, xzr, x<fold3>
    sbcs x<fold4>, xzr, x<fold4>
    sbcs x<fold5>, xzr, x<fold5>
    sbcs x<fold6>, xzr, x<fold6>
    sbcs x<fold7>, xzr, x<fold7>
    sbcs x<fold8>, xzr, x<fold8>
    sbcs x<fold9>, xzr, x<fold9>
    sbc x<fold10>, x<complement_top>, x<fold10>
    umov x<cached0>, v0.d[0]
    // Set aside S-F(C) in v6-v11 for the future imaginary result. The bias keeps this
    // difference positive for every independent choice of input below 2p.
    subs x<sum_word>, x<fold0>, x<cached0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    sbcs x<sum_word>, x<fold1>, x<cached0>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    sbcs x<sum_word>, x<fold2>, x<cached0>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    sbcs x<sum_word>, x<fold3>, x<cached0>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    sbcs x<sum_word>, x<fold4>, x<cached0>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    sbcs x<sum_word>, x<fold5>, x<cached0>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    sbcs x<sum_word>, x<fold6>, x<cached0>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    sbcs x<sum_word>, x<fold7>, x<cached0>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    sbcs x<sum_word>, x<fold8>, x<cached0>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    sbcs x<sum_word>, x<fold9>, x<cached0>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    sbc x<sum_word>, x<fold10>, x<cached0>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    // In the scalar fold words form the real numerator F(C)+S. This second use of S
    // shares the entire preceding complement.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<fold1>, x<fold1>, xzr
    sbcs x<fold2>, x<fold2>, xzr
    sbcs x<fold3>, x<fold3>, xzr
    sbcs x<fold4>, x<fold4>, xzr
    sbcs x<fold5>, x<fold5>, xzr
    sbcs x<fold6>, x<fold6>, xzr
    sbcs x<fold7>, x<fold7>, xzr
    sbcs x<fold8>, x<fold8>, xzr
    sbcs x<fold9>, x<fold9>, xzr
    sbcs x<fold10>, x<fold10>, xzr
    sbc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_correction>
    // Move S-F(C) to v0-v5 and pack the canonical real coefficient into v6-v11. Defer
    // its store until the E zone has read both full inputs for this slot.
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<fold1>
    ins v6.d[1], x<fold2>
    fmov d7, x<fold3>
    ins v7.d[1], x<fold4>
    fmov d8, x<fold5>
    ins v8.d[1], x<fold6>
    fmov d9, x<fold7>
    ins v9.d[1], x<fold8>
    fmov d10, x<fold9>
    ins v10.d[1], x<fold10>
    dup v11.2d, x<top>
slothy_zone10_end:

// Slot 3, sum product E = (a0+a1)*(b0+b1). v0-v5 hold S-F(C) for the imaginary result
// and v6-v11 hold the canonical real result pending its store.
slothy_zone11_begin:
    ldr x<block_a0>, [x1, #528] // @slothy:reads=[batch_word66]
    ldr x<block_a1>, [x1, #536] // @slothy:reads=[batch_word67]
    ldr x<block_b0>, [x1, #616] // @slothy:reads=[batch_word77]
    ldr x<block_b1>, [x1, #624] // @slothy:reads=[batch_word78]
    // Add the two full coefficients before splitting each operand. Here native0..10
    // denote words of a0+a1, then of b0+b1. left_sum and right_sum later denote sums
    // of halves of those operands.
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #544] // @slothy:reads=[batch_word68]
    ldr x<block_a1>, [x1, #552] // @slothy:reads=[batch_word69]
    ldr x<block_b0>, [x1, #632] // @slothy:reads=[batch_word79]
    ldr x<block_b1>, [x1, #640] // @slothy:reads=[batch_word80]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #560] // @slothy:reads=[batch_word70]
    ldr x<block_a1>, [x1, #568] // @slothy:reads=[batch_word71]
    ldr x<block_b0>, [x1, #648] // @slothy:reads=[batch_word81]
    ldr x<block_b1>, [x1, #656] // @slothy:reads=[batch_word82]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #576] // @slothy:reads=[batch_word72]
    ldr x<block_a1>, [x1, #584] // @slothy:reads=[batch_word73]
    ldr x<block_b0>, [x1, #664] // @slothy:reads=[batch_word83]
    ldr x<block_b1>, [x1, #672] // @slothy:reads=[batch_word84]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #592] // @slothy:reads=[batch_word74]
    ldr x<block_a1>, [x1, #600] // @slothy:reads=[batch_word75]
    ldr x<block_b0>, [x1, #680] // @slothy:reads=[batch_word85]
    ldr x<block_b1>, [x1, #688] // @slothy:reads=[batch_word86]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #608] // @slothy:reads=[batch_word76]
    ldr x<block_b0>, [x1, #696] // @slothy:reads=[batch_word87]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    ldr x<block_a0>, [x2, #528] // @slothy:reads=[batch_word66]
    ldr x<block_a1>, [x2, #536] // @slothy:reads=[batch_word67]
    ldr x<block_b0>, [x2, #616] // @slothy:reads=[batch_word77]
    ldr x<block_b1>, [x2, #624] // @slothy:reads=[batch_word78]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #544] // @slothy:reads=[batch_word68]
    ldr x<block_a1>, [x2, #552] // @slothy:reads=[batch_word69]
    ldr x<block_b0>, [x2, #632] // @slothy:reads=[batch_word79]
    ldr x<block_b1>, [x2, #640] // @slothy:reads=[batch_word80]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #560] // @slothy:reads=[batch_word70]
    ldr x<block_a1>, [x2, #568] // @slothy:reads=[batch_word71]
    ldr x<block_b0>, [x2, #648] // @slothy:reads=[batch_word81]
    ldr x<block_b1>, [x2, #656] // @slothy:reads=[batch_word82]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #576] // @slothy:reads=[batch_word72]
    ldr x<block_a1>, [x2, #584] // @slothy:reads=[batch_word73]
    ldr x<block_b0>, [x2, #664] // @slothy:reads=[batch_word83]
    ldr x<block_b1>, [x2, #672] // @slothy:reads=[batch_word84]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #592] // @slothy:reads=[batch_word74]
    ldr x<block_a1>, [x2, #600] // @slothy:reads=[batch_word75]
    ldr x<block_b0>, [x2, #680] // @slothy:reads=[batch_word85]
    ldr x<block_b1>, [x2, #688] // @slothy:reads=[batch_word86]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #608] // @slothy:reads=[batch_word76]
    ldr x<block_b0>, [x2, #696] // @slothy:reads=[batch_word87]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v12.4s, v<slices>.4s, v<odd>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v13.4s, v<slices>.4s, v<odd>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v14.4s, v<slices>.4s, v<odd>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v15.4s, v<slices>.4s, v<odd>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v16.4s, v<slices>.4s, v<odd>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v17.4s, v<slices>.4s, v<odd>.4s
    and v17.16b, v17.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    // All the current slot's sum operands have now been read. Store the cached real
    // coefficient at out+528 before reusing v6-v11 for the two SIMD diagonals. v0-v5
    // still hold the imaginary correction.
    str q6, [x0, #528] // @slothy:writes=[batch_word66,batch_word67]
    str q7, [x0, #544] // @slothy:writes=[batch_word68,batch_word69]
    str q8, [x0, #560] // @slothy:writes=[batch_word70,batch_word71]
    str q9, [x0, #576] // @slothy:writes=[batch_word72,batch_word73]
    str q10, [x0, #592] // @slothy:writes=[batch_word74,batch_word75]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #608] // @slothy:writes=[batch_word76]
    // Pair neighboring digits for both halves. ADDP builds even+odd factors for the
    // paired-column sum products.
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v12.2d, v13.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v14.2d, v15.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v16.2d, v17.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v12.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v12.4s
    umlal v<even_product>.2d, v<ga0>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v13.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v12.4s
    umlal v<even_product>.2d, v<ga1>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v13.4s
    umlal v<even_product>.2d, v<ga0>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v14.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v12.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v12.4s
    umlal v<even_product>.2d, v<ga2>.2s, v13.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v13.4s
    umlal v<even_product>.2d, v<ga1>.2s, v14.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v14.4s
    umlal v<even_product>.2d, v<ga0>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v15.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v12.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v12.4s
    umlal v<even_product>.2d, v<ga3>.2s, v13.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v13.4s
    umlal v<even_product>.2d, v<ga2>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v14.4s
    umlal v<even_product>.2d, v<ga1>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v15.4s
    umlal v<even_product>.2d, v<ga0>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v16.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    // Multiply the high three-word blocks of the native half sums into the upper
    // product words.
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v12.2s
    umull2 v12.2d, v<ga5>.4s, v12.4s
    umlal v<even_product>.2d, v<ga4>.2s, v13.2s
    umlal2 v12.2d, v<ga4>.4s, v13.4s
    umlal v<even_product>.2d, v<ga3>.2s, v14.2s
    umlal2 v12.2d, v<ga3>.4s, v14.4s
    umlal v<even_product>.2d, v<ga2>.2s, v15.2s
    umlal2 v12.2d, v<ga2>.4s, v15.4s
    umlal v<even_product>.2d, v<ga1>.2s, v16.2s
    umlal2 v12.2d, v<ga1>.4s, v16.4s
    umlal v<even_product>.2d, v<ga0>.2s, v17.2s
    umlal2 v12.2d, v<ga0>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v12.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v12.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v13.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v13.4s
    umlal v<even_product>.2d, v<ga4>.2s, v14.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v14.4s
    umlal v<even_product>.2d, v<ga3>.2s, v15.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v15.4s
    umlal v<even_product>.2d, v<ga2>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v16.4s
    umlal v<even_product>.2d, v<ga1>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v12.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    // Multiply the three-word absolute differences da and db into middle0..5.
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v14.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v14.4s
    umlal v<even_product>.2d, v<ga4>.2s, v15.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v15.4s
    umlal v<even_product>.2d, v<ga3>.2s, v16.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v16.4s
    umlal v<even_product>.2d, v<ga2>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v15.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v15.4s
    umlal v<even_product>.2d, v<ga4>.2s, v16.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v16.4s
    umlal v<even_product>.2d, v<ga3>.2s, v17.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v16.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v16.4s
    umlal v<even_product>.2d, v<ga4>.2s, v17.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v17.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v17.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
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
    // upper = H + floor(M/Y). The following lower_block additions form lower = L +
    // Y*(M mod Y), including its carry.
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
    // Form 17*lower by adding a four-bit shift across the words.
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    // Add (17*lower)<<24 to upper. fold0..10 now represent F(E).
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    umov x<cached0>, v0.d[0]
    // Read S-F(C) from v0-v5 and add F(E) across all eleven words. The result
    // represents the imaginary numerator with its positive bias.
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    // Rotate the low word r back into the quotient as K*r at word 9, implementing
    // division by W modulo p.
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    // Compare the biased quotient with p+1, then remove one or p+1 with a single
    // borrow chain.
    cmp x<top>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<fold1>, x<fold1>, xzr
    sbcs x<fold2>, x<fold2>, xzr
    sbcs x<fold3>, x<fold3>, xzr
    sbcs x<fold4>, x<fold4>, xzr
    sbcs x<fold5>, x<fold5>, xzr
    sbcs x<fold6>, x<fold6>, xzr
    sbcs x<fold7>, x<fold7>, xzr
    sbcs x<fold8>, x<fold8>, xzr
    sbcs x<fold9>, x<fold9>, xzr
    sbcs x<fold10>, x<fold10>, xzr
    sbc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_correction>
    // Store the eleven canonical imaginary words starting at out+616. The real
    // coefficient for this slot was written after the input sums were read.
    str x<fold1>, [x0, #616] // @slothy:writes=[batch_word77]
    str x<fold2>, [x0, #624] // @slothy:writes=[batch_word78]
    str x<fold3>, [x0, #632] // @slothy:writes=[batch_word79]
    str x<fold4>, [x0, #640] // @slothy:writes=[batch_word80]
    str x<fold5>, [x0, #648] // @slothy:writes=[batch_word81]
    str x<fold6>, [x0, #656] // @slothy:writes=[batch_word82]
    str x<fold7>, [x0, #664] // @slothy:writes=[batch_word83]
    str x<fold8>, [x0, #672] // @slothy:writes=[batch_word84]
    str x<fold9>, [x0, #680] // @slothy:writes=[batch_word85]
    str x<fold10>, [x0, #688] // @slothy:writes=[batch_word86]
    str x<top>, [x0, #696] // @slothy:writes=[batch_word87]
slothy_zone11_end:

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
.size fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
