// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__23
// @tags: fp2, montgomery, ulazy2p-ucano, word-complement, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__21
// @note: Complement the imaginary folded diagonal against 2^32*p+2^64 so both word-aligned Montgomery quotients are positive and prebiased.

// x0 = out, x1 = a, x2 = b. Eleven little-endian words per coefficient, inputs in [0,2p), outputs in [0,p), R = 2^704.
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
.global fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano:
    // Three zones compute C, D and E in order. The first caches F(C). The second
    // prepares both the real output and the imaginary correction. The third reads the
    // input sums before storing the real output, so exact input/output aliasing is
    // safe.
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
// Zone 0, real diagonal C = a0*b0. Read the two real coefficients at byte +0 and
// split each at word 5. The folded C stays live for D and E.
slothy_zone0_begin:
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #80] // @slothy:reads=[field_buffers]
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
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #80] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb0>.4s, v<slices>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb1>.4s, v<slices>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb2>.4s, v<slices>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb3>.4s, v<slices>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb4>.4s, v<slices>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    // gs0..5 exchange the even and odd digit pairs of the right operand. UMULL/UMLAL
    // take matching halves for even columns. The rotated operand supplies the two
    // different parity combinations for odd columns.
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    // Column k sums all products whose digit indices add to k. acc0/acc1 alternate as
    // each imports the preceding carry with USRA #30. SLI and USHR pack settled
    // 30-bit digits into pairs of 64-bit output words for L and H.
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    // Begin the native P in parallel with those vector columns. Split each six-word
    // half sum again at bit 192. da and db are magnitudes of high-minus-low. Save the
    // borrow masks to recover the sign of their product during interpolation.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v6.2d, v<acc1>.2d, #30
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    umull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #60
    ushr v7.2d, v<acc0>.2d, #4
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v7.2d, v<acc1>.2d, #26
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #56
    ushr v8.2d, v<acc0>.2d, #8
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // First three-word native leaf, the low block product. Its bottom two words use a
    // second subtractive Karatsuba split. The two diagonal products and one signed
    // difference product recover the sum of the two cross terms. MUL and UMULH return
    // the low and high words of each multiplication.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v8.2d, v<acc1>.2d, #22
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #52
    ushr v9.2d, v<acc0>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v9.2d, v<acc1>.2d, #18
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
    umull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v10.2d, v<acc1>.2d, #14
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
    umull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v10.2d, v<acc0>.2d, #44
    ushr v11.2d, v<acc0>.2d, #20
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v11.2d, v<acc1>.2d, #10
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #40
    ushr v<paired_word6>.2d, v<acc0>.2d, #24
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word6>.2d, v<acc1>.2d, #6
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #36
    ushr v<paired_word7>.2d, v<acc0>.2d, #28
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #2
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #32
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #62
    ushr v<paired_word8>.2d, v<acc1>.2d, #2
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #28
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word8>.2d, v<acc1>.2d, #58
    ushr v<paired_word9>.2d, v<acc1>.2d, #6
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #24
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word9>.2d, v<acc1>.2d, #54
    ushr v<paired_word10>.2d, v<acc1>.2d, #10
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word10>.2d, v<acc0>.2d, #20
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v6.d[0]
    // Interpolate the outer bit-320 split. product0..10 hold P. Subtract the full
    // SIMD diagonal L from lane 0 and H from lane 1. The remaining eleven-word value
    // is M = uL*vH + uH*vL.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v7.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v8.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<paired_word6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<paired_word7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<paired_word8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<paired_word9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v6.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v7.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v8.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v9.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v10.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v11.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<paired_word6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<paired_word7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<paired_word8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<paired_word9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<paired_word10>.d[1]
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
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<paired_word6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<paired_word7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<paired_word8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<paired_word9>.d[0]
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

// Zone 1, imaginary diagonal D = a1*b1. Read the coefficients at byte +88. The
// previous zone left F(C) packed in v0-v5.
slothy_zone1_begin:
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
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
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #168] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb0>.4s, v<slices>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb1>.4s, v<slices>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb2>.4s, v<slices>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb3>.4s, v<slices>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb4>.4s, v<slices>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    // Rotate the right digit pairs for odd columns. The low and high half products
    // advance in separate 64-bit lanes.
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v6.2d, v<acc1>.2d, #30
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    umull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #60
    ushr v7.2d, v<acc0>.2d, #4
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v7.2d, v<acc1>.2d, #26
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #56
    ushr v8.2d, v<acc0>.2d, #8
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v8.2d, v<acc1>.2d, #22
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #52
    ushr v9.2d, v<acc0>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v9.2d, v<acc1>.2d, #18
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
    umull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v10.2d, v<acc1>.2d, #14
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
    umull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v10.2d, v<acc0>.2d, #44
    ushr v11.2d, v<acc0>.2d, #20
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v11.2d, v<acc1>.2d, #10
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #40
    ushr v<paired_word6>.2d, v<acc0>.2d, #24
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word6>.2d, v<acc1>.2d, #6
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #36
    ushr v<paired_word7>.2d, v<acc0>.2d, #28
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #2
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #32
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #62
    ushr v<paired_word8>.2d, v<acc1>.2d, #2
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #28
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word8>.2d, v<acc1>.2d, #58
    ushr v<paired_word9>.2d, v<acc1>.2d, #6
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #24
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word9>.2d, v<acc1>.2d, #54
    ushr v<paired_word10>.2d, v<acc1>.2d, #10
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word10>.2d, v<acc0>.2d, #20
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v6.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v7.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v8.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<paired_word6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<paired_word7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<paired_word8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<paired_word9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v6.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v7.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v8.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v9.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v10.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v11.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<paired_word6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<paired_word7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<paired_word8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<paired_word9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<paired_word10>.d[1]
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
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<paired_word6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<paired_word7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<paired_word8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<paired_word9>.d[0]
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

// Zone 2, sum product E = (a0+a1)*(b0+b1). v0-v5 hold S-F(C) for the imaginary result
// and v6-v11 hold the canonical real result pending its store.
slothy_zone2_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    // Add the two full coefficients before splitting each operand. Here native0..10
    // denote words of a0+a1, then of b0+b1. left_sum and right_sum later denote sums
    // of halves of those operands.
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
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[field_buffers]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    fmov d<slices>, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb0>.4s, v<slices>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb1>.4s, v<slices>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb2>.4s, v<slices>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb3>.4s, v<slices>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    fmov d<slices>, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb4>.4s, v<slices>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    fmov d<slices>, x<window_low>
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
    // All the current slot's sum operands have now been read. Store the cached real
    // coefficient at out+0 before reusing v6-v11 for the two SIMD diagonals. v0-v5
    // still hold the imaginary correction.
    str q6, [x0, #0] // @slothy:writes=[field_buffers]
    str q7, [x0, #16] // @slothy:writes=[field_buffers]
    str q8, [x0, #32] // @slothy:writes=[field_buffers]
    str q9, [x0, #48] // @slothy:writes=[field_buffers]
    str q10, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    // Rotate the right digit pairs for odd columns. The low and high half products
    // advance in separate 64-bit lanes.
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v6.2d, v<acc1>.2d, #30
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    umull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #60
    ushr v7.2d, v<acc0>.2d, #4
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v7.2d, v<acc1>.2d, #26
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #56
    ushr v8.2d, v<acc0>.2d, #8
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Start the low three-word native leaf of P. Its bottom two-word product uses
    // three multiplications.
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v8.2d, v<acc1>.2d, #22
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #52
    ushr v9.2d, v<acc0>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v9.2d, v<acc1>.2d, #18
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
    umull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v10.2d, v<acc1>.2d, #14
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
    umull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v10.2d, v<acc0>.2d, #44
    ushr v11.2d, v<acc0>.2d, #20
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v11.2d, v<acc1>.2d, #10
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #40
    ushr v<paired_word6>.2d, v<acc0>.2d, #24
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word6>.2d, v<acc1>.2d, #6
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #36
    ushr v<paired_word7>.2d, v<acc0>.2d, #28
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #2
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #32
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word7>.2d, v<acc1>.2d, #62
    ushr v<paired_word8>.2d, v<acc1>.2d, #2
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #28
    // Restore the sign of the native difference product, combine it with both native
    // diagonals, and place the middle term at word 3 to recover P.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word8>.2d, v<acc1>.2d, #58
    ushr v<paired_word9>.2d, v<acc1>.2d, #6
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #24
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #30
    sli v<paired_word9>.2d, v<acc1>.2d, #54
    ushr v<paired_word10>.2d, v<acc1>.2d, #10
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word10>.2d, v<acc0>.2d, #20
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v6.d[0]
    // At the outer split, subtract SIMD lane 0 (L) and lane 1 (H) from P to obtain M.
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v7.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v8.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<paired_word6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<paired_word7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<paired_word8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<paired_word9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v6.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v7.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v8.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v9.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v10.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v11.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<paired_word6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<paired_word7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<paired_word8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<paired_word9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<paired_word10>.d[1]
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
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<paired_word6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<paired_word7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<paired_word8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<paired_word9>.d[0]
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
    // Store the eleven canonical imaginary words starting at out+88. The real
    // coefficient for this slot was written after the input sums were read.
    stp x<fold1>, x<fold2>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<fold3>, x<fold4>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<fold5>, x<fold6>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<fold7>, x<fold8>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<fold9>, x<fold10>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<top>, [x0, #168] // @slothy:writes=[field_buffers]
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
.size fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
