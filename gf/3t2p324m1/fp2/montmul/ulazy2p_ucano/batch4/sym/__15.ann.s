// @id: gf_fp2_4x_3t2p324m1_xp2a1_montmul_ulazy2p_ucano__15
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, three-aligned, batch4
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_montmul_ulazy2p_ucano__14
// @note: Read aligned pairs and use EXT for the late input windows of the three-coefficient pipeline with the shift/add common fold.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
//
// p = 3*2^324-1. Each Fp2 element stores the real coefficient at byte 0 and the
// imaginary coefficient at byte 48, both in little-endian 64-bit words.
// x<name> and v<name> are symbolic. Names such as x0 and v16 refer to architectural
// registers in this source.
//
// For a = a0 + i*a1 and b = b0 + i*b1, i^2 = -1. Each input coefficient may be as
// large as 2p-1. The scalar and vector paths compute these products.
//
// C = (a0 + a1)*b0
// D = (4p - a1)*(b0 + b1)       [NEON lane 0]
// E = a0*(4p - b0 + b1)         [NEON lane 1]
//
// C+D and C+E give the real and imaginary numerators modulo p. The native product
// carries an extra R so both outputs gain the unit bias consumed at the end.
//
// With W = 2^64 and Z = W^5, 48*Z = p+1 and R = W*Z. For T = L + Z*H, F(T) = H + 48*L
// represents T/Z in the field. Fold the common product once, fold D and E in their
// own lanes, then divide each combined fold by W.
//
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano:
    // One 160-byte frame serves all four 96-byte elements. Saving x30 also frees it
    // for a scalar Karatsuba correction. The four scheduling zones are the four
    // products in slot order.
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
    // Load v28-v31 once for all slots. They hold byte indices, per-digit shifts, a
    // 28-bit mask and the final group of 4p digits.
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
// Slot 0 uses byte offsets 0 through 95 in each buffer. Decode both operands here. At
// the next three slot entries, three of the four coefficients have already been
// decoded.
slothy_zone0_begin:
    // Each 14-byte step spans four 28-bit digits. TBL selects overlapping four-byte
    // pieces, USHL aligns them by zero or four bits, and AND masks the result. Three
    // windows cover all twelve digit positions of a coefficient.
    ldr q<block0>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldr q<block1>, [x1, #14] // @slothy:reads=[batch_word1,batch_word2,batch_word3]
    ldr q<block2>, [x1, #28] // @slothy:reads=[batch_word3,batch_word4,batch_word5]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v20.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v21.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v22.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldr q<block1>, [x1, #62] // @slothy:reads=[batch_word7,batch_word8,batch_word9]
    ldr q<block2>, [x1, #76] // @slothy:reads=[batch_word9,batch_word10,batch_word11]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v23.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v24.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v25.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldr q<block1>, [x2, #14] // @slothy:reads=[batch_word1,batch_word2,batch_word3]
    ldr q<block2>, [x2, #28] // @slothy:reads=[batch_word3,batch_word4,batch_word5]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v14.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v16.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v18.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldr q<block1>, [x2, #62] // @slothy:reads=[batch_word7,batch_word8,batch_word9]
    ldr q<block2>, [x2, #76] // @slothy:reads=[batch_word9,batch_word10,batch_word11]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    // Build the two Gauss products digit by digit. Four times each digit of p
    // dominates the matching input digit, so each subtraction here is nonnegative
    // without a borrow chain. ZIP places a D digit beside an E digit. EXT rotates the
    // right-hand pairs for odd-index cross products.
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v14.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v14.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v16.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v16.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v18.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v18.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    // The integer path reads the same operands as 64-bit words. ai holds a0+a1 and bd
    // holds b0. Split each after three words at J = 2^192 for the common product C.
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[batch_word10,batch_word11]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    // Vector column k accumulates all digit pairs with i+j=k. UMULL/UMLAL widen
    // 32-bit digits to two 64-bit sums. USRA takes the preceding column's carry above
    // bit 27 and SLI packs the settled low bits into word pairs.
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    // da and db hold low+high modulo J for additive Karatsuba. borrow_a and borrow_b
    // become all-ones masks when the corresponding additions carry. The masks recover
    // the missing multiples of J in the sum product.
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v14.4s
    umlal v<acc1>.2d, v<bank26>.2s, v14.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    // Seed carry with one while building the wrapped half-sum correction. It enters
    // word 3 of the middle coefficient, which itself starts at word 3 of C. The extra
    // unit therefore lands at word 6, exactly R = 2^384.
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    // Keep the top correction word in the saved link register x30. The lower two are
    // parked in the lanes of bank12 until the interpolation.
    adc x30, x<masked_a>, x<masked_b>
    // First three-word leaf, low halves. Its low 128-bit multiplication uses u0*v0,
    // u1*v1 and |u1-u0|*|v1-v0| for the low two words of each factor. The sign mask
    // reconstructs the cross term. Products involving word 2 are added explicitly.
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v16.4s
    umlal v<acc1>.2d, v<bank26>.2s, v16.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umlal v<acc1>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<acc1>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umlal v<acc1>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<acc1>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v18.4s
    umlal v<acc1>.2d, v<bank26>.2s, v18.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adc x<product5>, x<product5>, x<leaf_hi>
    // Second native leaf, high halves. The top input words are short, so the high
    // diagonal occupies five words.
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umlal v<acc1>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<acc1>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<acc1>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<acc1>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<acc1>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    // Stream the vector folds as high words of D and E become available. UZP
    // separates low and high 32-bit pieces of saved low words. UMLAL multiplies each
    // by 48 and adds the matching piece above bit 320. USRA transfers the 32-bit
    // carries within each lane.
    movi v<bank15>.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
    // Third native leaf. Multiply the wrapped half sums da and db into middle0..5,
    // using the same three-word formula.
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umlal v<acc1>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<acc1>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v14.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Subtract the low and high native diagonals from the half-sum product. Restore
    // its saved carry corrections, then add the middle coefficient starting at word
    // 3. The resulting product words represent C+R.
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v14.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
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
    adc x<middle5>, x<middle5>, x30
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v14.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    // L is the bottom five words of C+R. EXTR supplies adjacent bits of 2*L and ADCS
    // adds L, producing the six-word value triple = 3*L.
    lsl x<shift_word>, x<product0>, #1
    adds x<triple0>, x<shift_word>, x<product0>
    extr x<shift_word>, x<product1>, x<product0>, #63
    adcs x<triple1>, x<shift_word>, x<product1>
    extr x<shift_word>, x<product2>, x<product1>, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v14.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    // Fold C+R. Shift triple left by four and add it into product5..10, which held H.
    // These six words now hold H+48*L and stay live for both outputs.
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    mov x<modulus_top_plus_one>, #48
    // Real output. Add the lane-0 fold F(D) to the shared F(C+R).
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
    adc x<total5>, x<product10>, x<term>
    // For the combined fold W*q+r, total0 is r and total1..5 hold q. Since W^(-1) =
    // 48*W^4 modulo p, insert 48*r starting at quotient word 4. The resulting
    // representative S already includes +1 from R.
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    // p+1 has five zero low words. CMP of the top word decides S >= p+1. Carry clear
    // makes SBCS subtract the bias 1, while carry set selects subtraction of p+1.
    // Both paths produce the canonical unbiased residue.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[batch_word0,batch_word1]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[batch_word2,batch_word3]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[batch_word4,batch_word5]
    // Imaginary output. Reuse the same six scalar words with lane 1, F(E), then
    // rotate the low word and canonicalize.
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    // While the slot-0 imaginary carry chain is live, decode slot 1's a0 into
    // v20-v22, a1 into v23-v25 and b0 into v14/v16/v18. The vector instructions
    // preserve NZCV for the pending ADCS.
    ldr q<next_block0>, [x1, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldr q<next_block1>, [x1, #110] // @slothy:reads=[batch_word13,batch_word14,batch_word15]
    ldr q<next_block2>, [x1, #124] // @slothy:reads=[batch_word15,batch_word16,batch_word17]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldr q<next_block1>, [x1, #158] // @slothy:reads=[batch_word19,batch_word20,batch_word21]
    ldr q<next_block2>, [x1, #172] // @slothy:reads=[batch_word21,batch_word22,batch_word23]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x2, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldr q<next_block1>, [x2, #110] // @slothy:reads=[batch_word13,batch_word14,batch_word15]
    ldr q<next_block2>, [x2, #124] // @slothy:reads=[batch_word15,batch_word16,batch_word17]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v14.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v16.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v18.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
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
    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[batch_word6,batch_word7]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[batch_word8,batch_word9]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[batch_word10,batch_word11]
slothy_zone0_end:

// Slot 1 uses byte offsets 96 through 191 in each buffer. The previous slot left a0
// in v20-v22, a1 in v23-v25 and b0 in v14/v16/v18. Only b1 still needs its SIMD digit
// decode.
slothy_zone1_begin:
    ldr q<block0>, [x2, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldr q<block1>, [x2, #158] // @slothy:reads=[batch_word19,batch_word20,batch_word21]
    ldr q<block2>, [x2, #172] // @slothy:reads=[batch_word21,batch_word22,batch_word23]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    // ZIP the held digits with b1 to form (4p-a1, a0) on the left and (b0+b1,
    // 4p-b0+b1) on the right.
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v14.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v14.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v16.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v16.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v18.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v18.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    // Read whole words for (a0+a1)*b0 in parallel with the paired vector diagonals.
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #112] // @slothy:reads=[batch_word14,batch_word15]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #128] // @slothy:reads=[batch_word16,batch_word17]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #160] // @slothy:reads=[batch_word20,batch_word21]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldp x<bd2>, x<bd3>, [x2, #112] // @slothy:reads=[batch_word14,batch_word15]
    ldp x<bd4>, x<bd5>, [x2, #128] // @slothy:reads=[batch_word16,batch_word17]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v14.4s
    umlal v<acc1>.2d, v<bank26>.2s, v14.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    // Seed the half-sum correction with the R bias used by both outputs.
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v16.4s
    umlal v<acc1>.2d, v<bank26>.2s, v16.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umlal v<acc1>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<acc1>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umlal v<acc1>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<acc1>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v18.4s
    umlal v<acc1>.2d, v<bank26>.2s, v18.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umlal v<acc1>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<acc1>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<acc1>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<acc1>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<acc1>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    // Fold the low 320 bits of D and E into their respective upper words using 48 in
    // both lanes.
    movi v<bank15>.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umlal v<acc1>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<acc1>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v14.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Interpolate the native middle term, restore the half-sum corrections and
    // assemble C+R.
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v14.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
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
    adc x<middle5>, x<middle5>, x30
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v14.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    // Form triple = 3*L from the low five words of C+R.
    lsl x<shift_word>, x<product0>, #1
    adds x<triple0>, x<shift_word>, x<product0>
    extr x<shift_word>, x<product1>, x<product0>, #63
    adcs x<triple1>, x<shift_word>, x<product1>
    extr x<shift_word>, x<product2>, x<product1>, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v14.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    // Add triple << 4 to the upper words. product5..10 now hold the shared fold.
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    mov x<modulus_top_plus_one>, #48
    // Real output. Add the lane-0 fold F(D) to the shared F(C+R).
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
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
    stp x<total1>, x<total2>, [x0, #96] // @slothy:writes=[batch_word12,batch_word13]
    stp x<total3>, x<total4>, [x0, #112] // @slothy:writes=[batch_word14,batch_word15]
    stp x<total5>, x<fold_top>, [x0, #128] // @slothy:writes=[batch_word16,batch_word17]
    // Imaginary output. Reuse the same six scalar words with lane 1, F(E), then
    // rotate the low word and canonicalize.
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    // While the slot-1 imaginary carry chain is live, decode slot 2's a0 into
    // v20-v22, a1 into v23-v25 and b0 into v14/v16/v18. The vector instructions
    // preserve NZCV for the pending ADCS.
    ldr q<next_block0>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldr q<next_block1>, [x1, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    ldr q<next_block2>, [x1, #220] // @slothy:reads=[batch_word27,batch_word28,batch_word29]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    // Load the aligned chunks at +16 and +32 together. EXT with #14 and #12 recreates
    // the original coefficient-relative windows at +14 and +28.
    ldp q<next_block16>, q<next_block32>, [x1, #256] // @slothy:reads=[batch_word32,batch_word33,batch_word34,batch_word35]
    ext v<next_block1>.16b, v<next_block0>.16b, v<next_block16>.16b, #14
    ext v<next_block2>.16b, v<next_block16>.16b, v<next_block32>.16b, #12
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldr q<next_block1>, [x2, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    ldr q<next_block2>, [x2, #220] // @slothy:reads=[batch_word27,batch_word28,batch_word29]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v14.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v16.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v18.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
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
    stp x<total1>, x<total2>, [x0, #144] // @slothy:writes=[batch_word18,batch_word19]
    stp x<total3>, x<total4>, [x0, #160] // @slothy:writes=[batch_word20,batch_word21]
    stp x<total5>, x<fold_top>, [x0, #176] // @slothy:writes=[batch_word22,batch_word23]
slothy_zone1_end:

// Slot 2 uses byte offsets 192 through 287 in each buffer. The previous slot left a0
// in v20-v22, a1 in v23-v25 and b0 in v14/v16/v18. Only b1 still needs its SIMD digit
// decode.
slothy_zone2_begin:
    ldr q<block0>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    // Load the aligned chunks at +16 and +32 together. EXT with #14 and #12 recreates
    // the original coefficient-relative windows at +14 and +28.
    ldp q<block16>, q<block32>, [x2, #256] // @slothy:reads=[batch_word32,batch_word33,batch_word34,batch_word35]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    // ZIP the held digits with b1 to form (4p-a1, a0) on the left and (b0+b1,
    // 4p-b0+b1) on the right.
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v14.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v14.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v16.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v16.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v18.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v18.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    // Read whole words for (a0+a1)*b0 in parallel with the paired vector diagonals.
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #256] // @slothy:reads=[batch_word32,batch_word33]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #272] // @slothy:reads=[batch_word34,batch_word35]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<bd2>, x<bd3>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<bd4>, x<bd5>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v14.4s
    umlal v<acc1>.2d, v<bank26>.2s, v14.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    // Seed the half-sum correction with the R bias used by both outputs.
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v16.4s
    umlal v<acc1>.2d, v<bank26>.2s, v16.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umlal v<acc1>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<acc1>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umlal v<acc1>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<acc1>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v18.4s
    umlal v<acc1>.2d, v<bank26>.2s, v18.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umlal v<acc1>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<acc1>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<acc1>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<acc1>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<acc1>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    // Fold the low 320 bits of D and E into their respective upper words using 48 in
    // both lanes.
    movi v<bank15>.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umlal v<acc1>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<acc1>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v14.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Interpolate the native middle term, restore the half-sum corrections and
    // assemble C+R.
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v14.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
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
    adc x<middle5>, x<middle5>, x30
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v14.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    // Form triple = 3*L from the low five words of C+R.
    lsl x<shift_word>, x<product0>, #1
    adds x<triple0>, x<shift_word>, x<product0>
    extr x<shift_word>, x<product1>, x<product0>, #63
    adcs x<triple1>, x<shift_word>, x<product1>
    extr x<shift_word>, x<product2>, x<product1>, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v14.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    // Add triple << 4 to the upper words. product5..10 now hold the shared fold.
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    mov x<modulus_top_plus_one>, #48
    // Real output. Add the lane-0 fold F(D) to the shared F(C+R).
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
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
    stp x<total1>, x<total2>, [x0, #192] // @slothy:writes=[batch_word24,batch_word25]
    stp x<total3>, x<total4>, [x0, #208] // @slothy:writes=[batch_word26,batch_word27]
    stp x<total5>, x<fold_top>, [x0, #224] // @slothy:writes=[batch_word28,batch_word29]
    // Imaginary output. Reuse the same six scalar words with lane 1, F(E), then
    // rotate the low word and canonicalize.
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    // While the slot-2 imaginary carry chain is live, decode slot 3's a0 into
    // v20-v22, a1 into v23-v25 and b0 into v14/v16/v18. The vector instructions
    // preserve NZCV for the pending ADCS.
    ldr q<next_block0>, [x1, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp q<next_block16>, q<next_block32>, [x1, #304] // @slothy:reads=[batch_word38,batch_word39,batch_word40,batch_word41]
    ext v<next_block1>.16b, v<next_block0>.16b, v<next_block16>.16b, #14
    ext v<next_block2>.16b, v<next_block16>.16b, v<next_block32>.16b, #12
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #336] // @slothy:reads=[batch_word42,batch_word43]
    ldp q<next_block16>, q<next_block32>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45,batch_word46,batch_word47]
    ext v<next_block1>.16b, v<next_block0>.16b, v<next_block16>.16b, #14
    ext v<next_block2>.16b, v<next_block16>.16b, v<next_block32>.16b, #12
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x2, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp q<next_block16>, q<next_block32>, [x2, #304] // @slothy:reads=[batch_word38,batch_word39,batch_word40,batch_word41]
    ext v<next_block1>.16b, v<next_block0>.16b, v<next_block16>.16b, #14
    ext v<next_block2>.16b, v<next_block16>.16b, v<next_block32>.16b, #12
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v14.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v16.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v18.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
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
    stp x<total1>, x<total2>, [x0, #240] // @slothy:writes=[batch_word30,batch_word31]
    stp x<total3>, x<total4>, [x0, #256] // @slothy:writes=[batch_word32,batch_word33]
    stp x<total5>, x<fold_top>, [x0, #272] // @slothy:writes=[batch_word34,batch_word35]
slothy_zone2_end:

// Slot 3 uses byte offsets 288 through 383 in each buffer. The previous slot left a0
// in v20-v22, a1 in v23-v25 and b0 in v14/v16/v18. Only b1 still needs its SIMD digit
// decode.
slothy_zone3_begin:
    ldr q<block0>, [x2, #336] // @slothy:reads=[batch_word42,batch_word43]
    // Load the aligned chunks at +16 and +32 together. EXT with #14 and #12 recreates
    // the original coefficient-relative windows at +14 and +28.
    ldp q<block16>, q<block32>, [x2, #352] // @slothy:reads=[batch_word44,batch_word45,batch_word46,batch_word47]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    // ZIP the held digits with b1 to form (4p-a1, a0) on the left and (b0+b1,
    // 4p-b0+b1) on the right.
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v14.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v14.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v16.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v16.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v18.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v18.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    // Read whole words for (a0+a1)*b0 in parallel with the paired vector diagonals.
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #304] // @slothy:reads=[batch_word38,batch_word39]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #320] // @slothy:reads=[batch_word40,batch_word41]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #336] // @slothy:reads=[batch_word42,batch_word43]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #368] // @slothy:reads=[batch_word46,batch_word47]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp x<bd2>, x<bd3>, [x2, #304] // @slothy:reads=[batch_word38,batch_word39]
    ldp x<bd4>, x<bd5>, [x2, #320] // @slothy:reads=[batch_word40,batch_word41]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v14.4s
    umlal v<acc1>.2d, v<bank26>.2s, v14.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    // Seed the half-sum correction with the R bias used by both outputs.
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v16.4s
    umlal v<acc1>.2d, v<bank26>.2s, v16.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umlal v<acc1>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<acc1>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umlal v<acc1>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<acc1>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v18.4s
    umlal v<acc1>.2d, v<bank26>.2s, v18.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umlal v<acc1>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<acc1>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<acc1>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<acc1>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<acc1>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    // Fold the low 320 bits of D and E into their respective upper words using 48 in
    // both lanes.
    movi v<bank15>.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umlal v<acc1>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<acc1>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v14.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Interpolate the native middle term, restore the half-sum corrections and
    // assemble C+R.
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v14.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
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
    adc x<middle5>, x<middle5>, x30
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v14.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    // Form triple = 3*L from the low five words of C+R.
    lsl x<shift_word>, x<product0>, #1
    adds x<triple0>, x<shift_word>, x<product0>
    extr x<shift_word>, x<product1>, x<product0>, #63
    adcs x<triple1>, x<shift_word>, x<product1>
    extr x<shift_word>, x<product2>, x<product1>, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v14.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    // Add triple << 4 to the upper words. product5..10 now hold the shared fold.
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    mov x<modulus_top_plus_one>, #48
    // Real output. Add the lane-0 fold F(D) to the shared F(C+R).
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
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
    stp x<total1>, x<total2>, [x0, #288] // @slothy:writes=[batch_word36,batch_word37]
    stp x<total3>, x<total4>, [x0, #304] // @slothy:writes=[batch_word38,batch_word39]
    stp x<total5>, x<fold_top>, [x0, #320] // @slothy:writes=[batch_word40,batch_word41]
    // Imaginary output. Reuse the same six scalar words with lane 1, F(E), then
    // rotate the low word and canonicalize.
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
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
    stp x<total1>, x<total2>, [x0, #336] // @slothy:writes=[batch_word42,batch_word43]
    stp x<total3>, x<total4>, [x0, #352] // @slothy:writes=[batch_word44,batch_word45]
    stp x<total5>, x<fold_top>, [x0, #368] // @slothy:writes=[batch_word46,batch_word47]
slothy_zone3_end:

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
.size fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.section .rodata
.p2align 6
// In table order the four vectors encode the byte shuffle, shifts [0,-4,0,-4], mask
// 2^28-1, and four times the top group of p digits. The short final digit accounts
// for the 326-bit modulus.
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
